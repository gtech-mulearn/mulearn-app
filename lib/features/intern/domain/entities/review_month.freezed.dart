// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_month.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewMonth {

/// The month, by its first day.
 DateTime get month;/// The first and the last day in India on which its review can be sent:
/// around the end of the month.
 DateTime get opensOn; DateTime get closesOn;/// Whether it can be sent now.
 bool get isOpen;/// The review the intern sent for it. Null while there is none.
 String? get reviewId;/// What became of that one. Null for a status the app doesn't know.
 ReviewStatus? get status;/// What the Lead wrote about it.
 String? get reviewNote;/// How many of the month's days up to now were approved leave.
 int get leaveDays;/// The tasks due in the month, the first due first.
 List<NamedTask> get tasks;
/// Create a copy of ReviewMonth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewMonthCopyWith<ReviewMonth> get copyWith => _$ReviewMonthCopyWithImpl<ReviewMonth>(this as ReviewMonth, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewMonth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewMonth&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.opensOn, _this.opensOn) || other.opensOn == _this.opensOn)&&(identical(other.closesOn, _this.closesOn) || other.closesOn == _this.closesOn)&&(identical(other.isOpen, _this.isOpen) || other.isOpen == _this.isOpen)&&(identical(other.reviewId, _this.reviewId) || other.reviewId == _this.reviewId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.leaveDays, _this.leaveDays) || other.leaveDays == _this.leaveDays)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks));
}


@override
int get hashCode {
  final _this = this as ReviewMonth;
  return Object.hash(runtimeType,_this.month,_this.opensOn,_this.closesOn,_this.isOpen,_this.reviewId,_this.status,_this.reviewNote,_this.leaveDays,const DeepCollectionEquality().hash(_this.tasks));
}

@override
String toString() {
  final _this = this as ReviewMonth;
  return 'ReviewMonth(month: ${_this.month}, opensOn: ${_this.opensOn}, closesOn: ${_this.closesOn}, isOpen: ${_this.isOpen}, reviewId: ${_this.reviewId}, status: ${_this.status}, reviewNote: ${_this.reviewNote}, leaveDays: ${_this.leaveDays}, tasks: ${_this.tasks})';
}


}

/// @nodoc
abstract mixin class $ReviewMonthCopyWith<$Res>  {
  factory $ReviewMonthCopyWith(ReviewMonth value, $Res Function(ReviewMonth) _then) = _$ReviewMonthCopyWithImpl;
@useResult
$Res call({
 DateTime month, DateTime opensOn, DateTime closesOn, bool isOpen, String? reviewId, ReviewStatus? status, String? reviewNote, int leaveDays, List<NamedTask> tasks
});




}
/// @nodoc
class _$ReviewMonthCopyWithImpl<$Res>
    implements $ReviewMonthCopyWith<$Res> {
  _$ReviewMonthCopyWithImpl(this._self, this._then);

  final ReviewMonth _self;
  final $Res Function(ReviewMonth) _then;

/// Create a copy of ReviewMonth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? opensOn = null,Object? closesOn = null,Object? isOpen = null,Object? reviewId = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? leaveDays = null,Object? tasks = null,}) {
  return _then(ReviewMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,opensOn: null == opensOn ? _self.opensOn : opensOn // ignore: cast_nullable_to_non_nullable
as DateTime,closesOn: null == closesOn ? _self.closesOn : closesOn // ignore: cast_nullable_to_non_nullable
as DateTime,isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,reviewId: freezed == reviewId ? _self.reviewId : reviewId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReviewStatus?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,leaveDays: null == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<NamedTask>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewMonth].
extension ReviewMonthPatterns on ReviewMonth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewMonth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewMonth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewMonth value)  $default,){
final _that = this;
switch (_that) {
case _ReviewMonth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewMonth value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewMonth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime month,  DateTime opensOn,  DateTime closesOn,  bool isOpen,  String? reviewId,  ReviewStatus? status,  String? reviewNote,  int leaveDays,  List<NamedTask> tasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewMonth() when $default != null:
return $default(_that.month,_that.opensOn,_that.closesOn,_that.isOpen,_that.reviewId,_that.status,_that.reviewNote,_that.leaveDays,_that.tasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime month,  DateTime opensOn,  DateTime closesOn,  bool isOpen,  String? reviewId,  ReviewStatus? status,  String? reviewNote,  int leaveDays,  List<NamedTask> tasks)  $default,) {final _that = this;
switch (_that) {
case _ReviewMonth():
return $default(_that.month,_that.opensOn,_that.closesOn,_that.isOpen,_that.reviewId,_that.status,_that.reviewNote,_that.leaveDays,_that.tasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime month,  DateTime opensOn,  DateTime closesOn,  bool isOpen,  String? reviewId,  ReviewStatus? status,  String? reviewNote,  int leaveDays,  List<NamedTask> tasks)?  $default,) {final _that = this;
switch (_that) {
case _ReviewMonth() when $default != null:
return $default(_that.month,_that.opensOn,_that.closesOn,_that.isOpen,_that.reviewId,_that.status,_that.reviewNote,_that.leaveDays,_that.tasks);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewMonth extends ReviewMonth {
  const _ReviewMonth({required this.month, required this.opensOn, required this.closesOn, required this.isOpen, this.reviewId, this.status, this.reviewNote, this.leaveDays = 0,  List<NamedTask> tasks = const []}): _tasks = tasks,super._();
  

/// The month, by its first day.
@override final  DateTime month;
/// The first and the last day in India on which its review can be sent:
/// around the end of the month.
@override final  DateTime opensOn;
@override final  DateTime closesOn;
/// Whether it can be sent now.
@override final  bool isOpen;
/// The review the intern sent for it. Null while there is none.
@override final  String? reviewId;
/// What became of that one. Null for a status the app doesn't know.
@override final  ReviewStatus? status;
/// What the Lead wrote about it.
@override final  String? reviewNote;
/// How many of the month's days up to now were approved leave.
@override@JsonKey() final  int leaveDays;
/// The tasks due in the month, the first due first.
 final  List<NamedTask> _tasks;
/// The tasks due in the month, the first due first.
@override@JsonKey() List<NamedTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of ReviewMonth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewMonthCopyWith<_ReviewMonth> get copyWith => __$ReviewMonthCopyWithImpl<_ReviewMonth>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewMonth&&(identical(other.month, month) || other.month == month)&&(identical(other.opensOn, opensOn) || other.opensOn == opensOn)&&(identical(other.closesOn, closesOn) || other.closesOn == closesOn)&&(identical(other.isOpen, isOpen) || other.isOpen == isOpen)&&(identical(other.reviewId, reviewId) || other.reviewId == reviewId)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.leaveDays, leaveDays) || other.leaveDays == leaveDays)&&const DeepCollectionEquality().equals(other.tasks, _tasks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,opensOn,closesOn,isOpen,reviewId,status,reviewNote,leaveDays,const DeepCollectionEquality().hash(_tasks));
}

@override
String toString() {
    return 'ReviewMonth(month: $month, opensOn: $opensOn, closesOn: $closesOn, isOpen: $isOpen, reviewId: $reviewId, status: $status, reviewNote: $reviewNote, leaveDays: $leaveDays, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class _$ReviewMonthCopyWith<$Res> implements $ReviewMonthCopyWith<$Res> {
  factory _$ReviewMonthCopyWith(_ReviewMonth value, $Res Function(_ReviewMonth) _then) = __$ReviewMonthCopyWithImpl;
@override @useResult
$Res call({
 DateTime month, DateTime opensOn, DateTime closesOn, bool isOpen, String? reviewId, ReviewStatus? status, String? reviewNote, int leaveDays, List<NamedTask> tasks
});




}
/// @nodoc
class __$ReviewMonthCopyWithImpl<$Res>
    implements _$ReviewMonthCopyWith<$Res> {
  __$ReviewMonthCopyWithImpl(this._self, this._then);

  final _ReviewMonth _self;
  final $Res Function(_ReviewMonth) _then;

/// Create a copy of ReviewMonth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? opensOn = null,Object? closesOn = null,Object? isOpen = null,Object? reviewId = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? leaveDays = null,Object? tasks = null,}) {
  return _then(_ReviewMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,opensOn: null == opensOn ? _self.opensOn : opensOn // ignore: cast_nullable_to_non_nullable
as DateTime,closesOn: null == closesOn ? _self.closesOn : closesOn // ignore: cast_nullable_to_non_nullable
as DateTime,isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,reviewId: freezed == reviewId ? _self.reviewId : reviewId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReviewStatus?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,leaveDays: null == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<NamedTask>,
  ));
}


}

// dart format on
