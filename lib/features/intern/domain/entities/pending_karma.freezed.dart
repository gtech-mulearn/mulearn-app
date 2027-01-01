// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_karma.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PendingKarma {

 String get taskId; String get title;/// About what it brings if the Appraiser agrees with the Lead.
 int? get karma; DateTime? get submittedAt;
/// Create a copy of PendingKarma
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingKarmaCopyWith<PendingKarma> get copyWith => _$PendingKarmaCopyWithImpl<PendingKarma>(this as PendingKarma, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingKarma;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingKarma&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt));
}


@override
int get hashCode {
  final _this = this as PendingKarma;
  return Object.hash(runtimeType,_this.taskId,_this.title,_this.karma,_this.submittedAt);
}

@override
String toString() {
  final _this = this as PendingKarma;
  return 'PendingKarma(taskId: ${_this.taskId}, title: ${_this.title}, karma: ${_this.karma}, submittedAt: ${_this.submittedAt})';
}


}

/// @nodoc
abstract mixin class $PendingKarmaCopyWith<$Res>  {
  factory $PendingKarmaCopyWith(PendingKarma value, $Res Function(PendingKarma) _then) = _$PendingKarmaCopyWithImpl;
@useResult
$Res call({
 String taskId, String title, int? karma, DateTime? submittedAt
});




}
/// @nodoc
class _$PendingKarmaCopyWithImpl<$Res>
    implements $PendingKarmaCopyWith<$Res> {
  _$PendingKarmaCopyWithImpl(this._self, this._then);

  final PendingKarma _self;
  final $Res Function(PendingKarma) _then;

/// Create a copy of PendingKarma
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? title = null,Object? karma = freezed,Object? submittedAt = freezed,}) {
  return _then(PendingKarma(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingKarma].
extension PendingKarmaPatterns on PendingKarma {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingKarma value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingKarma() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingKarma value)  $default,){
final _that = this;
switch (_that) {
case _PendingKarma():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingKarma value)?  $default,){
final _that = this;
switch (_that) {
case _PendingKarma() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  String title,  int? karma,  DateTime? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingKarma() when $default != null:
return $default(_that.taskId,_that.title,_that.karma,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  String title,  int? karma,  DateTime? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _PendingKarma():
return $default(_that.taskId,_that.title,_that.karma,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  String title,  int? karma,  DateTime? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _PendingKarma() when $default != null:
return $default(_that.taskId,_that.title,_that.karma,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc


class _PendingKarma implements PendingKarma {
  const _PendingKarma({required this.taskId, required this.title, this.karma, this.submittedAt});
  

@override final  String taskId;
@override final  String title;
/// About what it brings if the Appraiser agrees with the Lead.
@override final  int? karma;
@override final  DateTime? submittedAt;

/// Create a copy of PendingKarma
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingKarmaCopyWith<_PendingKarma> get copyWith => __$PendingKarmaCopyWithImpl<_PendingKarma>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingKarma&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.title, title) || other.title == title)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,taskId,title,karma,submittedAt);
}

@override
String toString() {
    return 'PendingKarma(taskId: $taskId, title: $title, karma: $karma, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$PendingKarmaCopyWith<$Res> implements $PendingKarmaCopyWith<$Res> {
  factory _$PendingKarmaCopyWith(_PendingKarma value, $Res Function(_PendingKarma) _then) = __$PendingKarmaCopyWithImpl;
@override @useResult
$Res call({
 String taskId, String title, int? karma, DateTime? submittedAt
});




}
/// @nodoc
class __$PendingKarmaCopyWithImpl<$Res>
    implements _$PendingKarmaCopyWith<$Res> {
  __$PendingKarmaCopyWithImpl(this._self, this._then);

  final _PendingKarma _self;
  final $Res Function(_PendingKarma) _then;

/// Create a copy of PendingKarma
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? title = null,Object? karma = freezed,Object? submittedAt = freezed,}) {
  return _then(_PendingKarma(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
