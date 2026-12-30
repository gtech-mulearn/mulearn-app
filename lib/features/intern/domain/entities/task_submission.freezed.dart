// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_submission.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskSubmission {

 String get link;/// Why it is late; only a late task has one.
 String get lateReason;
/// Create a copy of TaskSubmission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskSubmissionCopyWith<TaskSubmission> get copyWith => _$TaskSubmissionCopyWithImpl<TaskSubmission>(this as TaskSubmission, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TaskSubmission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskSubmission&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.lateReason, _this.lateReason) || other.lateReason == _this.lateReason));
}


@override
int get hashCode {
  final _this = this as TaskSubmission;
  return Object.hash(runtimeType,_this.link,_this.lateReason);
}

@override
String toString() {
  final _this = this as TaskSubmission;
  return 'TaskSubmission(link: ${_this.link}, lateReason: ${_this.lateReason})';
}


}

/// @nodoc
abstract mixin class $TaskSubmissionCopyWith<$Res>  {
  factory $TaskSubmissionCopyWith(TaskSubmission value, $Res Function(TaskSubmission) _then) = _$TaskSubmissionCopyWithImpl;
@useResult
$Res call({
 String link, String lateReason
});




}
/// @nodoc
class _$TaskSubmissionCopyWithImpl<$Res>
    implements $TaskSubmissionCopyWith<$Res> {
  _$TaskSubmissionCopyWithImpl(this._self, this._then);

  final TaskSubmission _self;
  final $Res Function(TaskSubmission) _then;

/// Create a copy of TaskSubmission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? link = null,Object? lateReason = null,}) {
  return _then(TaskSubmission(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String,lateReason: null == lateReason ? _self.lateReason : lateReason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskSubmission].
extension TaskSubmissionPatterns on TaskSubmission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskSubmission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskSubmission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskSubmission value)  $default,){
final _that = this;
switch (_that) {
case _TaskSubmission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskSubmission value)?  $default,){
final _that = this;
switch (_that) {
case _TaskSubmission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String link,  String lateReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskSubmission() when $default != null:
return $default(_that.link,_that.lateReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String link,  String lateReason)  $default,) {final _that = this;
switch (_that) {
case _TaskSubmission():
return $default(_that.link,_that.lateReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String link,  String lateReason)?  $default,) {final _that = this;
switch (_that) {
case _TaskSubmission() when $default != null:
return $default(_that.link,_that.lateReason);case _:
  return null;

}
}

}

/// @nodoc


class _TaskSubmission extends TaskSubmission {
  const _TaskSubmission({required this.link, this.lateReason = ''}): super._();
  

@override final  String link;
/// Why it is late; only a late task has one.
@override@JsonKey() final  String lateReason;

/// Create a copy of TaskSubmission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskSubmissionCopyWith<_TaskSubmission> get copyWith => __$TaskSubmissionCopyWithImpl<_TaskSubmission>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskSubmission&&(identical(other.link, link) || other.link == link)&&(identical(other.lateReason, lateReason) || other.lateReason == lateReason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,link,lateReason);
}

@override
String toString() {
    return 'TaskSubmission(link: $link, lateReason: $lateReason)';
}


}

/// @nodoc
abstract mixin class _$TaskSubmissionCopyWith<$Res> implements $TaskSubmissionCopyWith<$Res> {
  factory _$TaskSubmissionCopyWith(_TaskSubmission value, $Res Function(_TaskSubmission) _then) = __$TaskSubmissionCopyWithImpl;
@override @useResult
$Res call({
 String link, String lateReason
});




}
/// @nodoc
class __$TaskSubmissionCopyWithImpl<$Res>
    implements _$TaskSubmissionCopyWith<$Res> {
  __$TaskSubmissionCopyWithImpl(this._self, this._then);

  final _TaskSubmission _self;
  final $Res Function(_TaskSubmission) _then;

/// Create a copy of TaskSubmission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? link = null,Object? lateReason = null,}) {
  return _then(_TaskSubmission(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String,lateReason: null == lateReason ? _self.lateReason : lateReason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
