// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetDraft {

 DateTime get day; TimesheetText get text; List<TimesheetTask> get tasks;
/// Create a copy of TimesheetDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetDraftCopyWith<TimesheetDraft> get copyWith => _$TimesheetDraftCopyWithImpl<TimesheetDraft>(this as TimesheetDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetDraft&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks));
}


@override
int get hashCode {
  final _this = this as TimesheetDraft;
  return Object.hash(runtimeType,_this.day,_this.text,const DeepCollectionEquality().hash(_this.tasks));
}

@override
String toString() {
  final _this = this as TimesheetDraft;
  return 'TimesheetDraft(day: ${_this.day}, text: ${_this.text}, tasks: ${_this.tasks})';
}


}

/// @nodoc
abstract mixin class $TimesheetDraftCopyWith<$Res>  {
  factory $TimesheetDraftCopyWith(TimesheetDraft value, $Res Function(TimesheetDraft) _then) = _$TimesheetDraftCopyWithImpl;
@useResult
$Res call({
 DateTime day, TimesheetText text, List<TimesheetTask> tasks
});


$TimesheetTextCopyWith<$Res> get text;

}
/// @nodoc
class _$TimesheetDraftCopyWithImpl<$Res>
    implements $TimesheetDraftCopyWith<$Res> {
  _$TimesheetDraftCopyWithImpl(this._self, this._then);

  final TimesheetDraft _self;
  final $Res Function(TimesheetDraft) _then;

/// Create a copy of TimesheetDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? text = null,Object? tasks = null,}) {
  return _then(TimesheetDraft(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TimesheetText,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TimesheetTask>,
  ));
}
/// Create a copy of TimesheetDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<$Res> get text {
  
  return $TimesheetTextCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}
}


/// Adds pattern-matching-related methods to [TimesheetDraft].
extension TimesheetDraftPatterns on TimesheetDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetDraft value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetDraft value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  TimesheetText text,  List<TimesheetTask> tasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetDraft() when $default != null:
return $default(_that.day,_that.text,_that.tasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  TimesheetText text,  List<TimesheetTask> tasks)  $default,) {final _that = this;
switch (_that) {
case _TimesheetDraft():
return $default(_that.day,_that.text,_that.tasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  TimesheetText text,  List<TimesheetTask> tasks)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetDraft() when $default != null:
return $default(_that.day,_that.text,_that.tasks);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetDraft extends TimesheetDraft {
  const _TimesheetDraft({required this.day, required this.text,  List<TimesheetTask> tasks = const []}): _tasks = tasks,super._();
  

@override final  DateTime day;
@override final  TimesheetText text;
 final  List<TimesheetTask> _tasks;
@override@JsonKey() List<TimesheetTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of TimesheetDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetDraftCopyWith<_TimesheetDraft> get copyWith => __$TimesheetDraftCopyWithImpl<_TimesheetDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetDraft&&(identical(other.day, day) || other.day == day)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.tasks, _tasks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,text,const DeepCollectionEquality().hash(_tasks));
}

@override
String toString() {
    return 'TimesheetDraft(day: $day, text: $text, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class _$TimesheetDraftCopyWith<$Res> implements $TimesheetDraftCopyWith<$Res> {
  factory _$TimesheetDraftCopyWith(_TimesheetDraft value, $Res Function(_TimesheetDraft) _then) = __$TimesheetDraftCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, TimesheetText text, List<TimesheetTask> tasks
});


@override $TimesheetTextCopyWith<$Res> get text;

}
/// @nodoc
class __$TimesheetDraftCopyWithImpl<$Res>
    implements _$TimesheetDraftCopyWith<$Res> {
  __$TimesheetDraftCopyWithImpl(this._self, this._then);

  final _TimesheetDraft _self;
  final $Res Function(_TimesheetDraft) _then;

/// Create a copy of TimesheetDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? text = null,Object? tasks = null,}) {
  return _then(_TimesheetDraft(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TimesheetText,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TimesheetTask>,
  ));
}

/// Create a copy of TimesheetDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<$Res> get text {
  
  return $TimesheetTextCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}
}

// dart format on
