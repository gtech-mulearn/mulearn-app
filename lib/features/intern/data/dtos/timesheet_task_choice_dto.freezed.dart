// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_task_choice_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimesheetTaskChoiceDto {

 String get taskId;@JsonKey(fromJson: textOrNull) String? get title;@JsonKey(fromJson: textOrNull) String? get status;@JsonKey(fromJson: tryParseDay) DateTime? get deadline;@JsonKey(fromJson: textOrNull) String? get outputLink;
/// Create a copy of TimesheetTaskChoiceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetTaskChoiceDtoCopyWith<TimesheetTaskChoiceDto> get copyWith => _$TimesheetTaskChoiceDtoCopyWithImpl<TimesheetTaskChoiceDto>(this as TimesheetTaskChoiceDto, _$identity);

  /// Serializes this TimesheetTaskChoiceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimesheetTaskChoiceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetTaskChoiceDto&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&(identical(other.outputLink, _this.outputLink) || other.outputLink == _this.outputLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimesheetTaskChoiceDto;
  return Object.hash(runtimeType,_this.taskId,_this.title,_this.status,_this.deadline,_this.outputLink);
}

@override
String toString() {
  final _this = this as TimesheetTaskChoiceDto;
  return 'TimesheetTaskChoiceDto(taskId: ${_this.taskId}, title: ${_this.title}, status: ${_this.status}, deadline: ${_this.deadline}, outputLink: ${_this.outputLink})';
}


}

/// @nodoc
abstract mixin class $TimesheetTaskChoiceDtoCopyWith<$Res>  {
  factory $TimesheetTaskChoiceDtoCopyWith(TimesheetTaskChoiceDto value, $Res Function(TimesheetTaskChoiceDto) _then) = _$TimesheetTaskChoiceDtoCopyWithImpl;
@useResult
$Res call({
 String taskId,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: tryParseDay) DateTime? deadline,@JsonKey(fromJson: textOrNull) String? outputLink
});




}
/// @nodoc
class _$TimesheetTaskChoiceDtoCopyWithImpl<$Res>
    implements $TimesheetTaskChoiceDtoCopyWith<$Res> {
  _$TimesheetTaskChoiceDtoCopyWithImpl(this._self, this._then);

  final TimesheetTaskChoiceDto _self;
  final $Res Function(TimesheetTaskChoiceDto) _then;

/// Create a copy of TimesheetTaskChoiceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? title = freezed,Object? status = freezed,Object? deadline = freezed,Object? outputLink = freezed,}) {
  return _then(TimesheetTaskChoiceDto(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,outputLink: freezed == outputLink ? _self.outputLink : outputLink // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetTaskChoiceDto].
extension TimesheetTaskChoiceDtoPatterns on TimesheetTaskChoiceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetTaskChoiceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetTaskChoiceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetTaskChoiceDto value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetTaskChoiceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetTaskChoiceDto value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetTaskChoiceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? deadline, @JsonKey(fromJson: textOrNull)  String? outputLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetTaskChoiceDto() when $default != null:
return $default(_that.taskId,_that.title,_that.status,_that.deadline,_that.outputLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? deadline, @JsonKey(fromJson: textOrNull)  String? outputLink)  $default,) {final _that = this;
switch (_that) {
case _TimesheetTaskChoiceDto():
return $default(_that.taskId,_that.title,_that.status,_that.deadline,_that.outputLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? deadline, @JsonKey(fromJson: textOrNull)  String? outputLink)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetTaskChoiceDto() when $default != null:
return $default(_that.taskId,_that.title,_that.status,_that.deadline,_that.outputLink);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimesheetTaskChoiceDto extends TimesheetTaskChoiceDto {
  const _TimesheetTaskChoiceDto({required this.taskId, @JsonKey(fromJson: textOrNull) this.title, @JsonKey(fromJson: textOrNull) this.status, @JsonKey(fromJson: tryParseDay) this.deadline, @JsonKey(fromJson: textOrNull) this.outputLink}): super._();
  factory _TimesheetTaskChoiceDto.fromJson(Map<String, dynamic> json) => _$TimesheetTaskChoiceDtoFromJson(json);

@override final  String taskId;
@override@JsonKey(fromJson: textOrNull) final  String? title;
@override@JsonKey(fromJson: textOrNull) final  String? status;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? deadline;
@override@JsonKey(fromJson: textOrNull) final  String? outputLink;

/// Create a copy of TimesheetTaskChoiceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetTaskChoiceDtoCopyWith<_TimesheetTaskChoiceDto> get copyWith => __$TimesheetTaskChoiceDtoCopyWithImpl<_TimesheetTaskChoiceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimesheetTaskChoiceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetTaskChoiceDto&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.outputLink, outputLink) || other.outputLink == outputLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,taskId,title,status,deadline,outputLink);
}

@override
String toString() {
    return 'TimesheetTaskChoiceDto(taskId: $taskId, title: $title, status: $status, deadline: $deadline, outputLink: $outputLink)';
}


}

/// @nodoc
abstract mixin class _$TimesheetTaskChoiceDtoCopyWith<$Res> implements $TimesheetTaskChoiceDtoCopyWith<$Res> {
  factory _$TimesheetTaskChoiceDtoCopyWith(_TimesheetTaskChoiceDto value, $Res Function(_TimesheetTaskChoiceDto) _then) = __$TimesheetTaskChoiceDtoCopyWithImpl;
@override @useResult
$Res call({
 String taskId,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: tryParseDay) DateTime? deadline,@JsonKey(fromJson: textOrNull) String? outputLink
});




}
/// @nodoc
class __$TimesheetTaskChoiceDtoCopyWithImpl<$Res>
    implements _$TimesheetTaskChoiceDtoCopyWith<$Res> {
  __$TimesheetTaskChoiceDtoCopyWithImpl(this._self, this._then);

  final _TimesheetTaskChoiceDto _self;
  final $Res Function(_TimesheetTaskChoiceDto) _then;

/// Create a copy of TimesheetTaskChoiceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? title = freezed,Object? status = freezed,Object? deadline = freezed,Object? outputLink = freezed,}) {
  return _then(_TimesheetTaskChoiceDto(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,outputLink: freezed == outputLink ? _self.outputLink : outputLink // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
