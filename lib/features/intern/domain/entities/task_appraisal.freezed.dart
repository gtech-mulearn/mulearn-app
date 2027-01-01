// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_appraisal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskAppraisal {

 int get karma; TaskRating? get rating;/// The Appraiser may set another one than the Lead did.
 TaskComplexity? get complexity; int get daysLate;/// How many percent were taken off for that. None if the reason for the
/// delay was accepted.
 int get lateCut;/// Why the Appraiser changed what the Lead suggested, if they did.
 String? get adjustmentReason; DateTime? get appraisedAt;
/// Create a copy of TaskAppraisal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskAppraisalCopyWith<TaskAppraisal> get copyWith => _$TaskAppraisalCopyWithImpl<TaskAppraisal>(this as TaskAppraisal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TaskAppraisal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskAppraisal&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.complexity, _this.complexity) || other.complexity == _this.complexity)&&(identical(other.daysLate, _this.daysLate) || other.daysLate == _this.daysLate)&&(identical(other.lateCut, _this.lateCut) || other.lateCut == _this.lateCut)&&(identical(other.adjustmentReason, _this.adjustmentReason) || other.adjustmentReason == _this.adjustmentReason)&&(identical(other.appraisedAt, _this.appraisedAt) || other.appraisedAt == _this.appraisedAt));
}


@override
int get hashCode {
  final _this = this as TaskAppraisal;
  return Object.hash(runtimeType,_this.karma,_this.rating,_this.complexity,_this.daysLate,_this.lateCut,_this.adjustmentReason,_this.appraisedAt);
}

@override
String toString() {
  final _this = this as TaskAppraisal;
  return 'TaskAppraisal(karma: ${_this.karma}, rating: ${_this.rating}, complexity: ${_this.complexity}, daysLate: ${_this.daysLate}, lateCut: ${_this.lateCut}, adjustmentReason: ${_this.adjustmentReason}, appraisedAt: ${_this.appraisedAt})';
}


}

/// @nodoc
abstract mixin class $TaskAppraisalCopyWith<$Res>  {
  factory $TaskAppraisalCopyWith(TaskAppraisal value, $Res Function(TaskAppraisal) _then) = _$TaskAppraisalCopyWithImpl;
@useResult
$Res call({
 int karma, TaskRating? rating, TaskComplexity? complexity, int daysLate, int lateCut, String? adjustmentReason, DateTime? appraisedAt
});




}
/// @nodoc
class _$TaskAppraisalCopyWithImpl<$Res>
    implements $TaskAppraisalCopyWith<$Res> {
  _$TaskAppraisalCopyWithImpl(this._self, this._then);

  final TaskAppraisal _self;
  final $Res Function(TaskAppraisal) _then;

/// Create a copy of TaskAppraisal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? karma = null,Object? rating = freezed,Object? complexity = freezed,Object? daysLate = null,Object? lateCut = null,Object? adjustmentReason = freezed,Object? appraisedAt = freezed,}) {
  return _then(TaskAppraisal(
karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as TaskRating?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as TaskComplexity?,daysLate: null == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int,lateCut: null == lateCut ? _self.lateCut : lateCut // ignore: cast_nullable_to_non_nullable
as int,adjustmentReason: freezed == adjustmentReason ? _self.adjustmentReason : adjustmentReason // ignore: cast_nullable_to_non_nullable
as String?,appraisedAt: freezed == appraisedAt ? _self.appraisedAt : appraisedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskAppraisal].
extension TaskAppraisalPatterns on TaskAppraisal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskAppraisal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskAppraisal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskAppraisal value)  $default,){
final _that = this;
switch (_that) {
case _TaskAppraisal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskAppraisal value)?  $default,){
final _that = this;
switch (_that) {
case _TaskAppraisal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int karma,  TaskRating? rating,  TaskComplexity? complexity,  int daysLate,  int lateCut,  String? adjustmentReason,  DateTime? appraisedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskAppraisal() when $default != null:
return $default(_that.karma,_that.rating,_that.complexity,_that.daysLate,_that.lateCut,_that.adjustmentReason,_that.appraisedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int karma,  TaskRating? rating,  TaskComplexity? complexity,  int daysLate,  int lateCut,  String? adjustmentReason,  DateTime? appraisedAt)  $default,) {final _that = this;
switch (_that) {
case _TaskAppraisal():
return $default(_that.karma,_that.rating,_that.complexity,_that.daysLate,_that.lateCut,_that.adjustmentReason,_that.appraisedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int karma,  TaskRating? rating,  TaskComplexity? complexity,  int daysLate,  int lateCut,  String? adjustmentReason,  DateTime? appraisedAt)?  $default,) {final _that = this;
switch (_that) {
case _TaskAppraisal() when $default != null:
return $default(_that.karma,_that.rating,_that.complexity,_that.daysLate,_that.lateCut,_that.adjustmentReason,_that.appraisedAt);case _:
  return null;

}
}

}

/// @nodoc


class _TaskAppraisal implements TaskAppraisal {
  const _TaskAppraisal({required this.karma, this.rating, this.complexity, this.daysLate = 0, this.lateCut = 0, this.adjustmentReason, this.appraisedAt});
  

@override final  int karma;
@override final  TaskRating? rating;
/// The Appraiser may set another one than the Lead did.
@override final  TaskComplexity? complexity;
@override@JsonKey() final  int daysLate;
/// How many percent were taken off for that. None if the reason for the
/// delay was accepted.
@override@JsonKey() final  int lateCut;
/// Why the Appraiser changed what the Lead suggested, if they did.
@override final  String? adjustmentReason;
@override final  DateTime? appraisedAt;

/// Create a copy of TaskAppraisal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskAppraisalCopyWith<_TaskAppraisal> get copyWith => __$TaskAppraisalCopyWithImpl<_TaskAppraisal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskAppraisal&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.complexity, complexity) || other.complexity == complexity)&&(identical(other.daysLate, daysLate) || other.daysLate == daysLate)&&(identical(other.lateCut, lateCut) || other.lateCut == lateCut)&&(identical(other.adjustmentReason, adjustmentReason) || other.adjustmentReason == adjustmentReason)&&(identical(other.appraisedAt, appraisedAt) || other.appraisedAt == appraisedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,karma,rating,complexity,daysLate,lateCut,adjustmentReason,appraisedAt);
}

@override
String toString() {
    return 'TaskAppraisal(karma: $karma, rating: $rating, complexity: $complexity, daysLate: $daysLate, lateCut: $lateCut, adjustmentReason: $adjustmentReason, appraisedAt: $appraisedAt)';
}


}

/// @nodoc
abstract mixin class _$TaskAppraisalCopyWith<$Res> implements $TaskAppraisalCopyWith<$Res> {
  factory _$TaskAppraisalCopyWith(_TaskAppraisal value, $Res Function(_TaskAppraisal) _then) = __$TaskAppraisalCopyWithImpl;
@override @useResult
$Res call({
 int karma, TaskRating? rating, TaskComplexity? complexity, int daysLate, int lateCut, String? adjustmentReason, DateTime? appraisedAt
});




}
/// @nodoc
class __$TaskAppraisalCopyWithImpl<$Res>
    implements _$TaskAppraisalCopyWith<$Res> {
  __$TaskAppraisalCopyWithImpl(this._self, this._then);

  final _TaskAppraisal _self;
  final $Res Function(_TaskAppraisal) _then;

/// Create a copy of TaskAppraisal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? karma = null,Object? rating = freezed,Object? complexity = freezed,Object? daysLate = null,Object? lateCut = null,Object? adjustmentReason = freezed,Object? appraisedAt = freezed,}) {
  return _then(_TaskAppraisal(
karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as TaskRating?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as TaskComplexity?,daysLate: null == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int,lateCut: null == lateCut ? _self.lateCut : lateCut // ignore: cast_nullable_to_non_nullable
as int,adjustmentReason: freezed == adjustmentReason ? _self.adjustmentReason : adjustmentReason // ignore: cast_nullable_to_non_nullable
as String?,appraisedAt: freezed == appraisedAt ? _self.appraisedAt : appraisedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
