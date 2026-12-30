// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_task_choice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetTaskChoice {

 String get id; String get title;/// Null for one the app doesn't know.
 InternTaskStatus? get status; DateTime? get deadline;/// The link to the work is stored already, from an earlier submission.
 bool get hasLink;
/// Create a copy of TimesheetTaskChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetTaskChoiceCopyWith<TimesheetTaskChoice> get copyWith => _$TimesheetTaskChoiceCopyWithImpl<TimesheetTaskChoice>(this as TimesheetTaskChoice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetTaskChoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetTaskChoice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&(identical(other.hasLink, _this.hasLink) || other.hasLink == _this.hasLink));
}


@override
int get hashCode {
  final _this = this as TimesheetTaskChoice;
  return Object.hash(runtimeType,_this.id,_this.title,_this.status,_this.deadline,_this.hasLink);
}

@override
String toString() {
  final _this = this as TimesheetTaskChoice;
  return 'TimesheetTaskChoice(id: ${_this.id}, title: ${_this.title}, status: ${_this.status}, deadline: ${_this.deadline}, hasLink: ${_this.hasLink})';
}


}

/// @nodoc
abstract mixin class $TimesheetTaskChoiceCopyWith<$Res>  {
  factory $TimesheetTaskChoiceCopyWith(TimesheetTaskChoice value, $Res Function(TimesheetTaskChoice) _then) = _$TimesheetTaskChoiceCopyWithImpl;
@useResult
$Res call({
 String id, String title, InternTaskStatus? status, DateTime? deadline, bool hasLink
});




}
/// @nodoc
class _$TimesheetTaskChoiceCopyWithImpl<$Res>
    implements $TimesheetTaskChoiceCopyWith<$Res> {
  _$TimesheetTaskChoiceCopyWithImpl(this._self, this._then);

  final TimesheetTaskChoice _self;
  final $Res Function(TimesheetTaskChoice) _then;

/// Create a copy of TimesheetTaskChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? status = freezed,Object? deadline = freezed,Object? hasLink = null,}) {
  return _then(TimesheetTaskChoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,hasLink: null == hasLink ? _self.hasLink : hasLink // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetTaskChoice].
extension TimesheetTaskChoicePatterns on TimesheetTaskChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetTaskChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetTaskChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetTaskChoice value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetTaskChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetTaskChoice value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetTaskChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  InternTaskStatus? status,  DateTime? deadline,  bool hasLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetTaskChoice() when $default != null:
return $default(_that.id,_that.title,_that.status,_that.deadline,_that.hasLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  InternTaskStatus? status,  DateTime? deadline,  bool hasLink)  $default,) {final _that = this;
switch (_that) {
case _TimesheetTaskChoice():
return $default(_that.id,_that.title,_that.status,_that.deadline,_that.hasLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  InternTaskStatus? status,  DateTime? deadline,  bool hasLink)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetTaskChoice() when $default != null:
return $default(_that.id,_that.title,_that.status,_that.deadline,_that.hasLink);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetTaskChoice extends TimesheetTaskChoice {
  const _TimesheetTaskChoice({required this.id, required this.title, this.status, this.deadline, this.hasLink = false}): super._();
  

@override final  String id;
@override final  String title;
/// Null for one the app doesn't know.
@override final  InternTaskStatus? status;
@override final  DateTime? deadline;
/// The link to the work is stored already, from an earlier submission.
@override@JsonKey() final  bool hasLink;

/// Create a copy of TimesheetTaskChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetTaskChoiceCopyWith<_TimesheetTaskChoice> get copyWith => __$TimesheetTaskChoiceCopyWithImpl<_TimesheetTaskChoice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetTaskChoice&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.hasLink, hasLink) || other.hasLink == hasLink));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,status,deadline,hasLink);
}

@override
String toString() {
    return 'TimesheetTaskChoice(id: $id, title: $title, status: $status, deadline: $deadline, hasLink: $hasLink)';
}


}

/// @nodoc
abstract mixin class _$TimesheetTaskChoiceCopyWith<$Res> implements $TimesheetTaskChoiceCopyWith<$Res> {
  factory _$TimesheetTaskChoiceCopyWith(_TimesheetTaskChoice value, $Res Function(_TimesheetTaskChoice) _then) = __$TimesheetTaskChoiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, InternTaskStatus? status, DateTime? deadline, bool hasLink
});




}
/// @nodoc
class __$TimesheetTaskChoiceCopyWithImpl<$Res>
    implements _$TimesheetTaskChoiceCopyWith<$Res> {
  __$TimesheetTaskChoiceCopyWithImpl(this._self, this._then);

  final _TimesheetTaskChoice _self;
  final $Res Function(_TimesheetTaskChoice) _then;

/// Create a copy of TimesheetTaskChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? status = freezed,Object? deadline = freezed,Object? hasLink = null,}) {
  return _then(_TimesheetTaskChoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,hasLink: null == hasLink ? _self.hasLink : hasLink // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
