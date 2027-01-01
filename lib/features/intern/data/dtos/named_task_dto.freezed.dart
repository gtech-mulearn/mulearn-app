// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'named_task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NamedTaskDto {

@JsonKey(fromJson: textOrNull) String? get taskId;@JsonKey(fromJson: textOrNull) String? get title;@JsonKey(fromJson: textOrNull) String? get status;@JsonKey(fromJson: textOrNull) String? get finalStatus;@JsonKey(fromJson: textOrNull) String? get remark;
/// Create a copy of NamedTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedTaskDtoCopyWith<NamedTaskDto> get copyWith => _$NamedTaskDtoCopyWithImpl<NamedTaskDto>(this as NamedTaskDto, _$identity);

  /// Serializes this NamedTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NamedTaskDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedTaskDto&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.finalStatus, _this.finalStatus) || other.finalStatus == _this.finalStatus)&&(identical(other.remark, _this.remark) || other.remark == _this.remark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NamedTaskDto;
  return Object.hash(runtimeType,_this.taskId,_this.title,_this.status,_this.finalStatus,_this.remark);
}

@override
String toString() {
  final _this = this as NamedTaskDto;
  return 'NamedTaskDto(taskId: ${_this.taskId}, title: ${_this.title}, status: ${_this.status}, finalStatus: ${_this.finalStatus}, remark: ${_this.remark})';
}


}

/// @nodoc
abstract mixin class $NamedTaskDtoCopyWith<$Res>  {
  factory $NamedTaskDtoCopyWith(NamedTaskDto value, $Res Function(NamedTaskDto) _then) = _$NamedTaskDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: textOrNull) String? taskId,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: textOrNull) String? finalStatus,@JsonKey(fromJson: textOrNull) String? remark
});




}
/// @nodoc
class _$NamedTaskDtoCopyWithImpl<$Res>
    implements $NamedTaskDtoCopyWith<$Res> {
  _$NamedTaskDtoCopyWithImpl(this._self, this._then);

  final NamedTaskDto _self;
  final $Res Function(NamedTaskDto) _then;

/// Create a copy of NamedTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = freezed,Object? title = freezed,Object? status = freezed,Object? finalStatus = freezed,Object? remark = freezed,}) {
  return _then(NamedTaskDto(
taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,finalStatus: freezed == finalStatus ? _self.finalStatus : finalStatus // ignore: cast_nullable_to_non_nullable
as String?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedTaskDto].
extension NamedTaskDtoPatterns on NamedTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _NamedTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _NamedTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: textOrNull)  String? taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: textOrNull)  String? finalStatus, @JsonKey(fromJson: textOrNull)  String? remark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedTaskDto() when $default != null:
return $default(_that.taskId,_that.title,_that.status,_that.finalStatus,_that.remark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: textOrNull)  String? taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: textOrNull)  String? finalStatus, @JsonKey(fromJson: textOrNull)  String? remark)  $default,) {final _that = this;
switch (_that) {
case _NamedTaskDto():
return $default(_that.taskId,_that.title,_that.status,_that.finalStatus,_that.remark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: textOrNull)  String? taskId, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: textOrNull)  String? finalStatus, @JsonKey(fromJson: textOrNull)  String? remark)?  $default,) {final _that = this;
switch (_that) {
case _NamedTaskDto() when $default != null:
return $default(_that.taskId,_that.title,_that.status,_that.finalStatus,_that.remark);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedTaskDto extends NamedTaskDto {
  const _NamedTaskDto({@JsonKey(fromJson: textOrNull) this.taskId, @JsonKey(fromJson: textOrNull) this.title, @JsonKey(fromJson: textOrNull) this.status, @JsonKey(fromJson: textOrNull) this.finalStatus, @JsonKey(fromJson: textOrNull) this.remark}): super._();
  factory _NamedTaskDto.fromJson(Map<String, dynamic> json) => _$NamedTaskDtoFromJson(json);

@override@JsonKey(fromJson: textOrNull) final  String? taskId;
@override@JsonKey(fromJson: textOrNull) final  String? title;
@override@JsonKey(fromJson: textOrNull) final  String? status;
@override@JsonKey(fromJson: textOrNull) final  String? finalStatus;
@override@JsonKey(fromJson: textOrNull) final  String? remark;

/// Create a copy of NamedTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedTaskDtoCopyWith<_NamedTaskDto> get copyWith => __$NamedTaskDtoCopyWithImpl<_NamedTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedTaskDto&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.finalStatus, finalStatus) || other.finalStatus == finalStatus)&&(identical(other.remark, remark) || other.remark == remark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,taskId,title,status,finalStatus,remark);
}

@override
String toString() {
    return 'NamedTaskDto(taskId: $taskId, title: $title, status: $status, finalStatus: $finalStatus, remark: $remark)';
}


}

/// @nodoc
abstract mixin class _$NamedTaskDtoCopyWith<$Res> implements $NamedTaskDtoCopyWith<$Res> {
  factory _$NamedTaskDtoCopyWith(_NamedTaskDto value, $Res Function(_NamedTaskDto) _then) = __$NamedTaskDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: textOrNull) String? taskId,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: textOrNull) String? finalStatus,@JsonKey(fromJson: textOrNull) String? remark
});




}
/// @nodoc
class __$NamedTaskDtoCopyWithImpl<$Res>
    implements _$NamedTaskDtoCopyWith<$Res> {
  __$NamedTaskDtoCopyWithImpl(this._self, this._then);

  final _NamedTaskDto _self;
  final $Res Function(_NamedTaskDto) _then;

/// Create a copy of NamedTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = freezed,Object? title = freezed,Object? status = freezed,Object? finalStatus = freezed,Object? remark = freezed,}) {
  return _then(_NamedTaskDto(
taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,finalStatus: freezed == finalStatus ? _self.finalStatus : finalStatus // ignore: cast_nullable_to_non_nullable
as String?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
