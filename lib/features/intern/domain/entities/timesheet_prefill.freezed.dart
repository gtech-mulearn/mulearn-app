// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_prefill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetPrefill {

/// The open and handed-in tasks that are due this week, the first due
/// first.
 List<TimesheetTaskChoice> get tasks;/// On approved leave there is nothing to log, not even yesterday.
 bool get onLeave;/// Why the intern can't log anything, in the backend's words: their
/// internship ended, hasn't started or isn't active.
 String? get refusal;/// The last day of an internship that ended.
 DateTime? get lastDay;
/// Create a copy of TimesheetPrefill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetPrefillCopyWith<TimesheetPrefill> get copyWith => _$TimesheetPrefillCopyWithImpl<TimesheetPrefill>(this as TimesheetPrefill, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetPrefill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetPrefill&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.onLeave, _this.onLeave) || other.onLeave == _this.onLeave)&&(identical(other.refusal, _this.refusal) || other.refusal == _this.refusal)&&(identical(other.lastDay, _this.lastDay) || other.lastDay == _this.lastDay));
}


@override
int get hashCode {
  final _this = this as TimesheetPrefill;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tasks),_this.onLeave,_this.refusal,_this.lastDay);
}

@override
String toString() {
  final _this = this as TimesheetPrefill;
  return 'TimesheetPrefill(tasks: ${_this.tasks}, onLeave: ${_this.onLeave}, refusal: ${_this.refusal}, lastDay: ${_this.lastDay})';
}


}

/// @nodoc
abstract mixin class $TimesheetPrefillCopyWith<$Res>  {
  factory $TimesheetPrefillCopyWith(TimesheetPrefill value, $Res Function(TimesheetPrefill) _then) = _$TimesheetPrefillCopyWithImpl;
@useResult
$Res call({
 List<TimesheetTaskChoice> tasks, bool onLeave, String? refusal, DateTime? lastDay
});




}
/// @nodoc
class _$TimesheetPrefillCopyWithImpl<$Res>
    implements $TimesheetPrefillCopyWith<$Res> {
  _$TimesheetPrefillCopyWithImpl(this._self, this._then);

  final TimesheetPrefill _self;
  final $Res Function(TimesheetPrefill) _then;

/// Create a copy of TimesheetPrefill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tasks = null,Object? onLeave = null,Object? refusal = freezed,Object? lastDay = freezed,}) {
  return _then(TimesheetPrefill(
tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TimesheetTaskChoice>,onLeave: null == onLeave ? _self.onLeave : onLeave // ignore: cast_nullable_to_non_nullable
as bool,refusal: freezed == refusal ? _self.refusal : refusal // ignore: cast_nullable_to_non_nullable
as String?,lastDay: freezed == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetPrefill].
extension TimesheetPrefillPatterns on TimesheetPrefill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetPrefill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetPrefill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetPrefill value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetPrefill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetPrefill value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetPrefill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TimesheetTaskChoice> tasks,  bool onLeave,  String? refusal,  DateTime? lastDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetPrefill() when $default != null:
return $default(_that.tasks,_that.onLeave,_that.refusal,_that.lastDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TimesheetTaskChoice> tasks,  bool onLeave,  String? refusal,  DateTime? lastDay)  $default,) {final _that = this;
switch (_that) {
case _TimesheetPrefill():
return $default(_that.tasks,_that.onLeave,_that.refusal,_that.lastDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TimesheetTaskChoice> tasks,  bool onLeave,  String? refusal,  DateTime? lastDay)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetPrefill() when $default != null:
return $default(_that.tasks,_that.onLeave,_that.refusal,_that.lastDay);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetPrefill extends TimesheetPrefill {
  const _TimesheetPrefill({ List<TimesheetTaskChoice> tasks = const [], this.onLeave = false, this.refusal, this.lastDay}): _tasks = tasks,super._();
  

/// The open and handed-in tasks that are due this week, the first due
/// first.
 final  List<TimesheetTaskChoice> _tasks;
/// The open and handed-in tasks that are due this week, the first due
/// first.
@override@JsonKey() List<TimesheetTaskChoice> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

/// On approved leave there is nothing to log, not even yesterday.
@override@JsonKey() final  bool onLeave;
/// Why the intern can't log anything, in the backend's words: their
/// internship ended, hasn't started or isn't active.
@override final  String? refusal;
/// The last day of an internship that ended.
@override final  DateTime? lastDay;

/// Create a copy of TimesheetPrefill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetPrefillCopyWith<_TimesheetPrefill> get copyWith => __$TimesheetPrefillCopyWithImpl<_TimesheetPrefill>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetPrefill&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.onLeave, onLeave) || other.onLeave == onLeave)&&(identical(other.refusal, refusal) || other.refusal == refusal)&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tasks),onLeave,refusal,lastDay);
}

@override
String toString() {
    return 'TimesheetPrefill(tasks: $tasks, onLeave: $onLeave, refusal: $refusal, lastDay: $lastDay)';
}


}

/// @nodoc
abstract mixin class _$TimesheetPrefillCopyWith<$Res> implements $TimesheetPrefillCopyWith<$Res> {
  factory _$TimesheetPrefillCopyWith(_TimesheetPrefill value, $Res Function(_TimesheetPrefill) _then) = __$TimesheetPrefillCopyWithImpl;
@override @useResult
$Res call({
 List<TimesheetTaskChoice> tasks, bool onLeave, String? refusal, DateTime? lastDay
});




}
/// @nodoc
class __$TimesheetPrefillCopyWithImpl<$Res>
    implements _$TimesheetPrefillCopyWith<$Res> {
  __$TimesheetPrefillCopyWithImpl(this._self, this._then);

  final _TimesheetPrefill _self;
  final $Res Function(_TimesheetPrefill) _then;

/// Create a copy of TimesheetPrefill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tasks = null,Object? onLeave = null,Object? refusal = freezed,Object? lastDay = freezed,}) {
  return _then(_TimesheetPrefill(
tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TimesheetTaskChoice>,onLeave: null == onLeave ? _self.onLeave : onLeave // ignore: cast_nullable_to_non_nullable
as bool,refusal: freezed == refusal ? _self.refusal : refusal // ignore: cast_nullable_to_non_nullable
as String?,lastDay: freezed == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
