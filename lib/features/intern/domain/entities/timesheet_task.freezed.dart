// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetTask {

 String get id; String get title;/// Null for one the app doesn't know.
 InternTaskStatus? get status; String? get remark;
/// Create a copy of TimesheetTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetTaskCopyWith<TimesheetTask> get copyWith => _$TimesheetTaskCopyWithImpl<TimesheetTask>(this as TimesheetTask, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetTask;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetTask&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.remark, _this.remark) || other.remark == _this.remark));
}


@override
int get hashCode {
  final _this = this as TimesheetTask;
  return Object.hash(runtimeType,_this.id,_this.title,_this.status,_this.remark);
}

@override
String toString() {
  final _this = this as TimesheetTask;
  return 'TimesheetTask(id: ${_this.id}, title: ${_this.title}, status: ${_this.status}, remark: ${_this.remark})';
}


}

/// @nodoc
abstract mixin class $TimesheetTaskCopyWith<$Res>  {
  factory $TimesheetTaskCopyWith(TimesheetTask value, $Res Function(TimesheetTask) _then) = _$TimesheetTaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, InternTaskStatus? status, String? remark
});




}
/// @nodoc
class _$TimesheetTaskCopyWithImpl<$Res>
    implements $TimesheetTaskCopyWith<$Res> {
  _$TimesheetTaskCopyWithImpl(this._self, this._then);

  final TimesheetTask _self;
  final $Res Function(TimesheetTask) _then;

/// Create a copy of TimesheetTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? status = freezed,Object? remark = freezed,}) {
  return _then(TimesheetTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetTask].
extension TimesheetTaskPatterns on TimesheetTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetTask value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetTask value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  InternTaskStatus? status,  String? remark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetTask() when $default != null:
return $default(_that.id,_that.title,_that.status,_that.remark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  InternTaskStatus? status,  String? remark)  $default,) {final _that = this;
switch (_that) {
case _TimesheetTask():
return $default(_that.id,_that.title,_that.status,_that.remark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  InternTaskStatus? status,  String? remark)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetTask() when $default != null:
return $default(_that.id,_that.title,_that.status,_that.remark);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetTask implements TimesheetTask {
  const _TimesheetTask({required this.id, required this.title, this.status, this.remark});
  

@override final  String id;
@override final  String title;
/// Null for one the app doesn't know.
@override final  InternTaskStatus? status;
@override final  String? remark;

/// Create a copy of TimesheetTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetTaskCopyWith<_TimesheetTask> get copyWith => __$TimesheetTaskCopyWithImpl<_TimesheetTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.remark, remark) || other.remark == remark));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,status,remark);
}

@override
String toString() {
    return 'TimesheetTask(id: $id, title: $title, status: $status, remark: $remark)';
}


}

/// @nodoc
abstract mixin class _$TimesheetTaskCopyWith<$Res> implements $TimesheetTaskCopyWith<$Res> {
  factory _$TimesheetTaskCopyWith(_TimesheetTask value, $Res Function(_TimesheetTask) _then) = __$TimesheetTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, InternTaskStatus? status, String? remark
});




}
/// @nodoc
class __$TimesheetTaskCopyWithImpl<$Res>
    implements _$TimesheetTaskCopyWith<$Res> {
  __$TimesheetTaskCopyWithImpl(this._self, this._then);

  final _TimesheetTask _self;
  final $Res Function(_TimesheetTask) _then;

/// Create a copy of TimesheetTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? status = freezed,Object? remark = freezed,}) {
  return _then(_TimesheetTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
