// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternActivity {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InternActivity);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InternActivity()';
}


}

/// @nodoc
class $InternActivityCopyWith<$Res>  {
$InternActivityCopyWith(InternActivity _, $Res Function(InternActivity) __);
}


/// Adds pattern-matching-related methods to [InternActivity].
extension InternActivityPatterns on InternActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoggedTimesheet value)?  timesheet,TResult Function( SentReview value)?  review,TResult Function( SubmittedTask value)?  task,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoggedTimesheet() when timesheet != null:
return timesheet(_that);case SentReview() when review != null:
return review(_that);case SubmittedTask() when task != null:
return task(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoggedTimesheet value)  timesheet,required TResult Function( SentReview value)  review,required TResult Function( SubmittedTask value)  task,}){
final _that = this;
switch (_that) {
case LoggedTimesheet():
return timesheet(_that);case SentReview():
return review(_that);case SubmittedTask():
return task(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoggedTimesheet value)?  timesheet,TResult? Function( SentReview value)?  review,TResult? Function( SubmittedTask value)?  task,}){
final _that = this;
switch (_that) {
case LoggedTimesheet() when timesheet != null:
return timesheet(_that);case SentReview() when review != null:
return review(_that);case SubmittedTask() when task != null:
return task(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( InternTimesheet sheet)?  timesheet,TResult Function( MonthlyReview review)?  review,TResult Function( InternTask task)?  task,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoggedTimesheet() when timesheet != null:
return timesheet(_that.sheet);case SentReview() when review != null:
return review(_that.review);case SubmittedTask() when task != null:
return task(_that.task);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( InternTimesheet sheet)  timesheet,required TResult Function( MonthlyReview review)  review,required TResult Function( InternTask task)  task,}) {final _that = this;
switch (_that) {
case LoggedTimesheet():
return timesheet(_that.sheet);case SentReview():
return review(_that.review);case SubmittedTask():
return task(_that.task);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( InternTimesheet sheet)?  timesheet,TResult? Function( MonthlyReview review)?  review,TResult? Function( InternTask task)?  task,}) {final _that = this;
switch (_that) {
case LoggedTimesheet() when timesheet != null:
return timesheet(_that.sheet);case SentReview() when review != null:
return review(_that.review);case SubmittedTask() when task != null:
return task(_that.task);case _:
  return null;

}
}

}

/// @nodoc


class LoggedTimesheet extends InternActivity {
  const LoggedTimesheet(this.sheet): super._();
  

 final  InternTimesheet sheet;

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoggedTimesheetCopyWith<LoggedTimesheet> get copyWith => _$LoggedTimesheetCopyWithImpl<LoggedTimesheet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoggedTimesheet&&(identical(other.sheet, sheet) || other.sheet == sheet));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sheet);
}

@override
String toString() {
    return 'InternActivity.timesheet(sheet: $sheet)';
}


}

/// @nodoc
abstract mixin class $LoggedTimesheetCopyWith<$Res> implements $InternActivityCopyWith<$Res> {
  factory $LoggedTimesheetCopyWith(LoggedTimesheet value, $Res Function(LoggedTimesheet) _then) = _$LoggedTimesheetCopyWithImpl;
@useResult
$Res call({
 InternTimesheet sheet
});


$InternTimesheetCopyWith<$Res> get sheet;

}
/// @nodoc
class _$LoggedTimesheetCopyWithImpl<$Res>
    implements $LoggedTimesheetCopyWith<$Res> {
  _$LoggedTimesheetCopyWithImpl(this._self, this._then);

  final LoggedTimesheet _self;
  final $Res Function(LoggedTimesheet) _then;

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sheet = null,}) {
  return _then(LoggedTimesheet(
null == sheet ? _self.sheet : sheet // ignore: cast_nullable_to_non_nullable
as InternTimesheet,
  ));
}

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTimesheetCopyWith<$Res> get sheet {
  
  return $InternTimesheetCopyWith<$Res>(_self.sheet, (value) {
    return _then(_self.copyWith(sheet: value));
  });
}
}

/// @nodoc


class SentReview extends InternActivity {
  const SentReview(this.review): super._();
  

 final  MonthlyReview review;

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentReviewCopyWith<SentReview> get copyWith => _$SentReviewCopyWithImpl<SentReview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SentReview&&(identical(other.review, review) || other.review == review));
}


@override
int get hashCode {
    return Object.hash(runtimeType,review);
}

@override
String toString() {
    return 'InternActivity.review(review: $review)';
}


}

/// @nodoc
abstract mixin class $SentReviewCopyWith<$Res> implements $InternActivityCopyWith<$Res> {
  factory $SentReviewCopyWith(SentReview value, $Res Function(SentReview) _then) = _$SentReviewCopyWithImpl;
@useResult
$Res call({
 MonthlyReview review
});


$MonthlyReviewCopyWith<$Res> get review;

}
/// @nodoc
class _$SentReviewCopyWithImpl<$Res>
    implements $SentReviewCopyWith<$Res> {
  _$SentReviewCopyWithImpl(this._self, this._then);

  final SentReview _self;
  final $Res Function(SentReview) _then;

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? review = null,}) {
  return _then(SentReview(
null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as MonthlyReview,
  ));
}

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthlyReviewCopyWith<$Res> get review {
  
  return $MonthlyReviewCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}

/// @nodoc


class SubmittedTask extends InternActivity {
  const SubmittedTask(this.task): super._();
  

 final  InternTask task;

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmittedTaskCopyWith<SubmittedTask> get copyWith => _$SubmittedTaskCopyWithImpl<SubmittedTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmittedTask&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode {
    return Object.hash(runtimeType,task);
}

@override
String toString() {
    return 'InternActivity.task(task: $task)';
}


}

/// @nodoc
abstract mixin class $SubmittedTaskCopyWith<$Res> implements $InternActivityCopyWith<$Res> {
  factory $SubmittedTaskCopyWith(SubmittedTask value, $Res Function(SubmittedTask) _then) = _$SubmittedTaskCopyWithImpl;
@useResult
$Res call({
 InternTask task
});


$InternTaskCopyWith<$Res> get task;

}
/// @nodoc
class _$SubmittedTaskCopyWithImpl<$Res>
    implements $SubmittedTaskCopyWith<$Res> {
  _$SubmittedTaskCopyWithImpl(this._self, this._then);

  final SubmittedTask _self;
  final $Res Function(SubmittedTask) _then;

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(SubmittedTask(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as InternTask,
  ));
}

/// Create a copy of InternActivity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTaskCopyWith<$Res> get task {
  
  return $InternTaskCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

// dart format on
