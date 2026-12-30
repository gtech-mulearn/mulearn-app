// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimesheetTaskDto {

@JsonKey(fromJson: textOrNull) String? get taskId;@JsonKey(fromJson: textOrNull) String? get title;@JsonKey(fromJson: textOrNull) String? get status;@JsonKey(fromJson: textOrNull) String? get remark;
/// Create a copy of TimesheetTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetTaskDtoCopyWith<TimesheetTaskDto> get copyWith => _$TimesheetTaskDtoCopyWithImpl<TimesheetTaskDto>(this as TimesheetTaskDto, _$identity);

  /// Serializes this TimesheetTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimesheetTaskDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetTaskDto&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.remark, _this.remark) || other.remark == _this.remark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimesheetTaskDto;
  return Object.hash(runtimeType,_this.taskId,_this.title,_this.status,_this.remark);
}

@override
String toString() {
  final _this = this as TimesheetTaskDto;
  return 'TimesheetTaskDto(taskId: ${_this.taskId}, title: ${_this.title}, status: ${_this.status}, remark: ${_this.remark})';
}


}

/// @nodoc
abstract mixin class $TimesheetTaskDtoCopyWith<$Res>  {
  factory $TimesheetTaskDtoCopyWith(TimesheetTaskDto value, $Res Function(TimesheetTaskDto) _then) = _$TimesheetTaskDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: textOrNull) String? taskId,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: textOrNull) String? remark
});




}
/// @nodoc
class _$TimesheetTaskDtoCopyWithImpl<$Res>
    implements $TimesheetTaskDtoCopyWith<$Res> {
  _$TimesheetTaskDtoCopyWithImpl(this._self, this._then);

  final TimesheetTaskDto _self;
  final $Res Function(TimesheetTaskDto) _then;

/// Create a copy of TimesheetTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = freezed,Object? title = freezed,Object? status = freezed,Object? remark = freezed,}) {
  return _then(TimesheetTaskDto(
taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetTaskDto].
extension TimesheetTaskDtoPatterns on TimesheetTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: textOrNull)  String? taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: textOrNull)  String? remark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetTaskDto() when $default != null:
return $default(_that.taskId,_that.title,_that.status,_that.remark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: textOrNull)  String? taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: textOrNull)  String? remark)  $default,) {final _that = this;
switch (_that) {
case _TimesheetTaskDto():
return $default(_that.taskId,_that.title,_that.status,_that.remark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: textOrNull)  String? taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: textOrNull)  String? remark)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetTaskDto() when $default != null:
return $default(_that.taskId,_that.title,_that.status,_that.remark);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimesheetTaskDto extends TimesheetTaskDto {
  const _TimesheetTaskDto({@JsonKey(fromJson: textOrNull) this.taskId, @JsonKey(fromJson: textOrNull) this.title, @JsonKey(fromJson: textOrNull) this.status, @JsonKey(fromJson: textOrNull) this.remark}): super._();
  factory _TimesheetTaskDto.fromJson(Map<String, dynamic> json) => _$TimesheetTaskDtoFromJson(json);

@override@JsonKey(fromJson: textOrNull) final  String? taskId;
@override@JsonKey(fromJson: textOrNull) final  String? title;
@override@JsonKey(fromJson: textOrNull) final  String? status;
@override@JsonKey(fromJson: textOrNull) final  String? remark;

/// Create a copy of TimesheetTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetTaskDtoCopyWith<_TimesheetTaskDto> get copyWith => __$TimesheetTaskDtoCopyWithImpl<_TimesheetTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimesheetTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetTaskDto&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.remark, remark) || other.remark == remark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,taskId,title,status,remark);
}

@override
String toString() {
    return 'TimesheetTaskDto(taskId: $taskId, title: $title, status: $status, remark: $remark)';
}


}

/// @nodoc
abstract mixin class _$TimesheetTaskDtoCopyWith<$Res> implements $TimesheetTaskDtoCopyWith<$Res> {
  factory _$TimesheetTaskDtoCopyWith(_TimesheetTaskDto value, $Res Function(_TimesheetTaskDto) _then) = __$TimesheetTaskDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: textOrNull) String? taskId,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: textOrNull) String? remark
});




}
/// @nodoc
class __$TimesheetTaskDtoCopyWithImpl<$Res>
    implements _$TimesheetTaskDtoCopyWith<$Res> {
  __$TimesheetTaskDtoCopyWithImpl(this._self, this._then);

  final _TimesheetTaskDto _self;
  final $Res Function(_TimesheetTaskDto) _then;

/// Create a copy of TimesheetTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = freezed,Object? title = freezed,Object? status = freezed,Object? remark = freezed,}) {
  return _then(_TimesheetTaskDto(
taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
