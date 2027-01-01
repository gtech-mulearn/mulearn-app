// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_appraisal_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskAppraisalDto {

@JsonKey(fromJson: intOrNull) int? get karma;@JsonKey(fromJson: textOrNull) String? get rating;@JsonKey(fromJson: textOrNull) String? get complexity;@JsonKey(fromJson: intOrNull) int? get daysLate;@JsonKey(fromJson: intOrNull) int? get lateCut;@JsonKey(fromJson: isTrue) bool get isAdjusted;@JsonKey(fromJson: textOrNull) String? get adjustmentReason;@JsonKey(fromJson: instantOrNull) DateTime? get appraisedAt;
/// Create a copy of TaskAppraisalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskAppraisalDtoCopyWith<TaskAppraisalDto> get copyWith => _$TaskAppraisalDtoCopyWithImpl<TaskAppraisalDto>(this as TaskAppraisalDto, _$identity);

  /// Serializes this TaskAppraisalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaskAppraisalDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskAppraisalDto&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.complexity, _this.complexity) || other.complexity == _this.complexity)&&(identical(other.daysLate, _this.daysLate) || other.daysLate == _this.daysLate)&&(identical(other.lateCut, _this.lateCut) || other.lateCut == _this.lateCut)&&(identical(other.isAdjusted, _this.isAdjusted) || other.isAdjusted == _this.isAdjusted)&&(identical(other.adjustmentReason, _this.adjustmentReason) || other.adjustmentReason == _this.adjustmentReason)&&(identical(other.appraisedAt, _this.appraisedAt) || other.appraisedAt == _this.appraisedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskAppraisalDto;
  return Object.hash(runtimeType,_this.karma,_this.rating,_this.complexity,_this.daysLate,_this.lateCut,_this.isAdjusted,_this.adjustmentReason,_this.appraisedAt);
}

@override
String toString() {
  final _this = this as TaskAppraisalDto;
  return 'TaskAppraisalDto(karma: ${_this.karma}, rating: ${_this.rating}, complexity: ${_this.complexity}, daysLate: ${_this.daysLate}, lateCut: ${_this.lateCut}, isAdjusted: ${_this.isAdjusted}, adjustmentReason: ${_this.adjustmentReason}, appraisedAt: ${_this.appraisedAt})';
}


}

/// @nodoc
abstract mixin class $TaskAppraisalDtoCopyWith<$Res>  {
  factory $TaskAppraisalDtoCopyWith(TaskAppraisalDto value, $Res Function(TaskAppraisalDto) _then) = _$TaskAppraisalDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: intOrNull) int? karma,@JsonKey(fromJson: textOrNull) String? rating,@JsonKey(fromJson: textOrNull) String? complexity,@JsonKey(fromJson: intOrNull) int? daysLate,@JsonKey(fromJson: intOrNull) int? lateCut,@JsonKey(fromJson: isTrue) bool isAdjusted,@JsonKey(fromJson: textOrNull) String? adjustmentReason,@JsonKey(fromJson: instantOrNull) DateTime? appraisedAt
});




}
/// @nodoc
class _$TaskAppraisalDtoCopyWithImpl<$Res>
    implements $TaskAppraisalDtoCopyWith<$Res> {
  _$TaskAppraisalDtoCopyWithImpl(this._self, this._then);

  final TaskAppraisalDto _self;
  final $Res Function(TaskAppraisalDto) _then;

/// Create a copy of TaskAppraisalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? karma = freezed,Object? rating = freezed,Object? complexity = freezed,Object? daysLate = freezed,Object? lateCut = freezed,Object? isAdjusted = null,Object? adjustmentReason = freezed,Object? appraisedAt = freezed,}) {
  return _then(TaskAppraisalDto(
karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as String?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as String?,daysLate: freezed == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int?,lateCut: freezed == lateCut ? _self.lateCut : lateCut // ignore: cast_nullable_to_non_nullable
as int?,isAdjusted: null == isAdjusted ? _self.isAdjusted : isAdjusted // ignore: cast_nullable_to_non_nullable
as bool,adjustmentReason: freezed == adjustmentReason ? _self.adjustmentReason : adjustmentReason // ignore: cast_nullable_to_non_nullable
as String?,appraisedAt: freezed == appraisedAt ? _self.appraisedAt : appraisedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskAppraisalDto].
extension TaskAppraisalDtoPatterns on TaskAppraisalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskAppraisalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskAppraisalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskAppraisalDto value)  $default,){
final _that = this;
switch (_that) {
case _TaskAppraisalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskAppraisalDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaskAppraisalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intOrNull)  int? karma, @JsonKey(fromJson: textOrNull)  String? rating, @JsonKey(fromJson: textOrNull)  String? complexity, @JsonKey(fromJson: intOrNull)  int? daysLate, @JsonKey(fromJson: intOrNull)  int? lateCut, @JsonKey(fromJson: isTrue)  bool isAdjusted, @JsonKey(fromJson: textOrNull)  String? adjustmentReason, @JsonKey(fromJson: instantOrNull)  DateTime? appraisedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskAppraisalDto() when $default != null:
return $default(_that.karma,_that.rating,_that.complexity,_that.daysLate,_that.lateCut,_that.isAdjusted,_that.adjustmentReason,_that.appraisedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intOrNull)  int? karma, @JsonKey(fromJson: textOrNull)  String? rating, @JsonKey(fromJson: textOrNull)  String? complexity, @JsonKey(fromJson: intOrNull)  int? daysLate, @JsonKey(fromJson: intOrNull)  int? lateCut, @JsonKey(fromJson: isTrue)  bool isAdjusted, @JsonKey(fromJson: textOrNull)  String? adjustmentReason, @JsonKey(fromJson: instantOrNull)  DateTime? appraisedAt)  $default,) {final _that = this;
switch (_that) {
case _TaskAppraisalDto():
return $default(_that.karma,_that.rating,_that.complexity,_that.daysLate,_that.lateCut,_that.isAdjusted,_that.adjustmentReason,_that.appraisedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: intOrNull)  int? karma, @JsonKey(fromJson: textOrNull)  String? rating, @JsonKey(fromJson: textOrNull)  String? complexity, @JsonKey(fromJson: intOrNull)  int? daysLate, @JsonKey(fromJson: intOrNull)  int? lateCut, @JsonKey(fromJson: isTrue)  bool isAdjusted, @JsonKey(fromJson: textOrNull)  String? adjustmentReason, @JsonKey(fromJson: instantOrNull)  DateTime? appraisedAt)?  $default,) {final _that = this;
switch (_that) {
case _TaskAppraisalDto() when $default != null:
return $default(_that.karma,_that.rating,_that.complexity,_that.daysLate,_that.lateCut,_that.isAdjusted,_that.adjustmentReason,_that.appraisedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskAppraisalDto extends TaskAppraisalDto {
  const _TaskAppraisalDto({@JsonKey(fromJson: intOrNull) this.karma, @JsonKey(fromJson: textOrNull) this.rating, @JsonKey(fromJson: textOrNull) this.complexity, @JsonKey(fromJson: intOrNull) this.daysLate, @JsonKey(fromJson: intOrNull) this.lateCut, @JsonKey(fromJson: isTrue) this.isAdjusted = false, @JsonKey(fromJson: textOrNull) this.adjustmentReason, @JsonKey(fromJson: instantOrNull) this.appraisedAt}): super._();
  factory _TaskAppraisalDto.fromJson(Map<String, dynamic> json) => _$TaskAppraisalDtoFromJson(json);

@override@JsonKey(fromJson: intOrNull) final  int? karma;
@override@JsonKey(fromJson: textOrNull) final  String? rating;
@override@JsonKey(fromJson: textOrNull) final  String? complexity;
@override@JsonKey(fromJson: intOrNull) final  int? daysLate;
@override@JsonKey(fromJson: intOrNull) final  int? lateCut;
@override@JsonKey(fromJson: isTrue) final  bool isAdjusted;
@override@JsonKey(fromJson: textOrNull) final  String? adjustmentReason;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? appraisedAt;

/// Create a copy of TaskAppraisalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskAppraisalDtoCopyWith<_TaskAppraisalDto> get copyWith => __$TaskAppraisalDtoCopyWithImpl<_TaskAppraisalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskAppraisalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskAppraisalDto&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.complexity, complexity) || other.complexity == complexity)&&(identical(other.daysLate, daysLate) || other.daysLate == daysLate)&&(identical(other.lateCut, lateCut) || other.lateCut == lateCut)&&(identical(other.isAdjusted, isAdjusted) || other.isAdjusted == isAdjusted)&&(identical(other.adjustmentReason, adjustmentReason) || other.adjustmentReason == adjustmentReason)&&(identical(other.appraisedAt, appraisedAt) || other.appraisedAt == appraisedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,karma,rating,complexity,daysLate,lateCut,isAdjusted,adjustmentReason,appraisedAt);
}

@override
String toString() {
    return 'TaskAppraisalDto(karma: $karma, rating: $rating, complexity: $complexity, daysLate: $daysLate, lateCut: $lateCut, isAdjusted: $isAdjusted, adjustmentReason: $adjustmentReason, appraisedAt: $appraisedAt)';
}


}

/// @nodoc
abstract mixin class _$TaskAppraisalDtoCopyWith<$Res> implements $TaskAppraisalDtoCopyWith<$Res> {
  factory _$TaskAppraisalDtoCopyWith(_TaskAppraisalDto value, $Res Function(_TaskAppraisalDto) _then) = __$TaskAppraisalDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: intOrNull) int? karma,@JsonKey(fromJson: textOrNull) String? rating,@JsonKey(fromJson: textOrNull) String? complexity,@JsonKey(fromJson: intOrNull) int? daysLate,@JsonKey(fromJson: intOrNull) int? lateCut,@JsonKey(fromJson: isTrue) bool isAdjusted,@JsonKey(fromJson: textOrNull) String? adjustmentReason,@JsonKey(fromJson: instantOrNull) DateTime? appraisedAt
});




}
/// @nodoc
class __$TaskAppraisalDtoCopyWithImpl<$Res>
    implements _$TaskAppraisalDtoCopyWith<$Res> {
  __$TaskAppraisalDtoCopyWithImpl(this._self, this._then);

  final _TaskAppraisalDto _self;
  final $Res Function(_TaskAppraisalDto) _then;

/// Create a copy of TaskAppraisalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? karma = freezed,Object? rating = freezed,Object? complexity = freezed,Object? daysLate = freezed,Object? lateCut = freezed,Object? isAdjusted = null,Object? adjustmentReason = freezed,Object? appraisedAt = freezed,}) {
  return _then(_TaskAppraisalDto(
karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as String?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as String?,daysLate: freezed == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int?,lateCut: freezed == lateCut ? _self.lateCut : lateCut // ignore: cast_nullable_to_non_nullable
as int?,isAdjusted: null == isAdjusted ? _self.isAdjusted : isAdjusted // ignore: cast_nullable_to_non_nullable
as bool,adjustmentReason: freezed == adjustmentReason ? _self.adjustmentReason : adjustmentReason // ignore: cast_nullable_to_non_nullable
as String?,appraisedAt: freezed == appraisedAt ? _self.appraisedAt : appraisedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
