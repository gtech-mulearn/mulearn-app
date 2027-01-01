// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_karma_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingKarmaDto {

 String get taskId; String get taskTitle;@JsonKey(fromJson: intOrNull) int? get pendingKarma;@JsonKey(fromJson: instantOrNull) DateTime? get submittedAt;
/// Create a copy of PendingKarmaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingKarmaDtoCopyWith<PendingKarmaDto> get copyWith => _$PendingKarmaDtoCopyWithImpl<PendingKarmaDto>(this as PendingKarmaDto, _$identity);

  /// Serializes this PendingKarmaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingKarmaDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingKarmaDto&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.taskTitle, _this.taskTitle) || other.taskTitle == _this.taskTitle)&&(identical(other.pendingKarma, _this.pendingKarma) || other.pendingKarma == _this.pendingKarma)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingKarmaDto;
  return Object.hash(runtimeType,_this.taskId,_this.taskTitle,_this.pendingKarma,_this.submittedAt);
}

@override
String toString() {
  final _this = this as PendingKarmaDto;
  return 'PendingKarmaDto(taskId: ${_this.taskId}, taskTitle: ${_this.taskTitle}, pendingKarma: ${_this.pendingKarma}, submittedAt: ${_this.submittedAt})';
}


}

/// @nodoc
abstract mixin class $PendingKarmaDtoCopyWith<$Res>  {
  factory $PendingKarmaDtoCopyWith(PendingKarmaDto value, $Res Function(PendingKarmaDto) _then) = _$PendingKarmaDtoCopyWithImpl;
@useResult
$Res call({
 String taskId, String taskTitle,@JsonKey(fromJson: intOrNull) int? pendingKarma,@JsonKey(fromJson: instantOrNull) DateTime? submittedAt
});




}
/// @nodoc
class _$PendingKarmaDtoCopyWithImpl<$Res>
    implements $PendingKarmaDtoCopyWith<$Res> {
  _$PendingKarmaDtoCopyWithImpl(this._self, this._then);

  final PendingKarmaDto _self;
  final $Res Function(PendingKarmaDto) _then;

/// Create a copy of PendingKarmaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? taskTitle = null,Object? pendingKarma = freezed,Object? submittedAt = freezed,}) {
  return _then(PendingKarmaDto(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,taskTitle: null == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String,pendingKarma: freezed == pendingKarma ? _self.pendingKarma : pendingKarma // ignore: cast_nullable_to_non_nullable
as int?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingKarmaDto].
extension PendingKarmaDtoPatterns on PendingKarmaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingKarmaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingKarmaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingKarmaDto value)  $default,){
final _that = this;
switch (_that) {
case _PendingKarmaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingKarmaDto value)?  $default,){
final _that = this;
switch (_that) {
case _PendingKarmaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  String taskTitle, @JsonKey(fromJson: intOrNull)  int? pendingKarma, @JsonKey(fromJson: instantOrNull)  DateTime? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingKarmaDto() when $default != null:
return $default(_that.taskId,_that.taskTitle,_that.pendingKarma,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  String taskTitle, @JsonKey(fromJson: intOrNull)  int? pendingKarma, @JsonKey(fromJson: instantOrNull)  DateTime? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _PendingKarmaDto():
return $default(_that.taskId,_that.taskTitle,_that.pendingKarma,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  String taskTitle, @JsonKey(fromJson: intOrNull)  int? pendingKarma, @JsonKey(fromJson: instantOrNull)  DateTime? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _PendingKarmaDto() when $default != null:
return $default(_that.taskId,_that.taskTitle,_that.pendingKarma,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingKarmaDto extends PendingKarmaDto {
  const _PendingKarmaDto({required this.taskId, required this.taskTitle, @JsonKey(fromJson: intOrNull) this.pendingKarma, @JsonKey(fromJson: instantOrNull) this.submittedAt}): super._();
  factory _PendingKarmaDto.fromJson(Map<String, dynamic> json) => _$PendingKarmaDtoFromJson(json);

@override final  String taskId;
@override final  String taskTitle;
@override@JsonKey(fromJson: intOrNull) final  int? pendingKarma;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? submittedAt;

/// Create a copy of PendingKarmaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingKarmaDtoCopyWith<_PendingKarmaDto> get copyWith => __$PendingKarmaDtoCopyWithImpl<_PendingKarmaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingKarmaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingKarmaDto&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.taskTitle, taskTitle) || other.taskTitle == taskTitle)&&(identical(other.pendingKarma, pendingKarma) || other.pendingKarma == pendingKarma)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,taskId,taskTitle,pendingKarma,submittedAt);
}

@override
String toString() {
    return 'PendingKarmaDto(taskId: $taskId, taskTitle: $taskTitle, pendingKarma: $pendingKarma, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$PendingKarmaDtoCopyWith<$Res> implements $PendingKarmaDtoCopyWith<$Res> {
  factory _$PendingKarmaDtoCopyWith(_PendingKarmaDto value, $Res Function(_PendingKarmaDto) _then) = __$PendingKarmaDtoCopyWithImpl;
@override @useResult
$Res call({
 String taskId, String taskTitle,@JsonKey(fromJson: intOrNull) int? pendingKarma,@JsonKey(fromJson: instantOrNull) DateTime? submittedAt
});




}
/// @nodoc
class __$PendingKarmaDtoCopyWithImpl<$Res>
    implements _$PendingKarmaDtoCopyWith<$Res> {
  __$PendingKarmaDtoCopyWithImpl(this._self, this._then);

  final _PendingKarmaDto _self;
  final $Res Function(_PendingKarmaDto) _then;

/// Create a copy of PendingKarmaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? taskTitle = null,Object? pendingKarma = freezed,Object? submittedAt = freezed,}) {
  return _then(_PendingKarmaDto(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,taskTitle: null == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String,pendingKarma: freezed == pendingKarma ? _self.pendingKarma : pendingKarma // ignore: cast_nullable_to_non_nullable
as int?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
