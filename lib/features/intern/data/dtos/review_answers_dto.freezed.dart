// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_answers_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewAnswersDto {

@JsonKey(fromJson: intOrNull) int? get rating;@JsonKey(fromJson: textOrNull) String? get learnings;@JsonKey(fromJson: textOrNull) String? get challengesFaced;@JsonKey(fromJson: textOrNull) String? get nextMonthPlan;
/// Create a copy of ReviewAnswersDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewAnswersDtoCopyWith<ReviewAnswersDto> get copyWith => _$ReviewAnswersDtoCopyWithImpl<ReviewAnswersDto>(this as ReviewAnswersDto, _$identity);

  /// Serializes this ReviewAnswersDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReviewAnswersDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewAnswersDto&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.learnings, _this.learnings) || other.learnings == _this.learnings)&&(identical(other.challengesFaced, _this.challengesFaced) || other.challengesFaced == _this.challengesFaced)&&(identical(other.nextMonthPlan, _this.nextMonthPlan) || other.nextMonthPlan == _this.nextMonthPlan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReviewAnswersDto;
  return Object.hash(runtimeType,_this.rating,_this.learnings,_this.challengesFaced,_this.nextMonthPlan);
}

@override
String toString() {
  final _this = this as ReviewAnswersDto;
  return 'ReviewAnswersDto(rating: ${_this.rating}, learnings: ${_this.learnings}, challengesFaced: ${_this.challengesFaced}, nextMonthPlan: ${_this.nextMonthPlan})';
}


}

/// @nodoc
abstract mixin class $ReviewAnswersDtoCopyWith<$Res>  {
  factory $ReviewAnswersDtoCopyWith(ReviewAnswersDto value, $Res Function(ReviewAnswersDto) _then) = _$ReviewAnswersDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: intOrNull) int? rating,@JsonKey(fromJson: textOrNull) String? learnings,@JsonKey(fromJson: textOrNull) String? challengesFaced,@JsonKey(fromJson: textOrNull) String? nextMonthPlan
});




}
/// @nodoc
class _$ReviewAnswersDtoCopyWithImpl<$Res>
    implements $ReviewAnswersDtoCopyWith<$Res> {
  _$ReviewAnswersDtoCopyWithImpl(this._self, this._then);

  final ReviewAnswersDto _self;
  final $Res Function(ReviewAnswersDto) _then;

/// Create a copy of ReviewAnswersDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rating = freezed,Object? learnings = freezed,Object? challengesFaced = freezed,Object? nextMonthPlan = freezed,}) {
  return _then(ReviewAnswersDto(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,learnings: freezed == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as String?,challengesFaced: freezed == challengesFaced ? _self.challengesFaced : challengesFaced // ignore: cast_nullable_to_non_nullable
as String?,nextMonthPlan: freezed == nextMonthPlan ? _self.nextMonthPlan : nextMonthPlan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewAnswersDto].
extension ReviewAnswersDtoPatterns on ReviewAnswersDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewAnswersDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewAnswersDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewAnswersDto value)  $default,){
final _that = this;
switch (_that) {
case _ReviewAnswersDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewAnswersDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewAnswersDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intOrNull)  int? rating, @JsonKey(fromJson: textOrNull)  String? learnings, @JsonKey(fromJson: textOrNull)  String? challengesFaced, @JsonKey(fromJson: textOrNull)  String? nextMonthPlan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewAnswersDto() when $default != null:
return $default(_that.rating,_that.learnings,_that.challengesFaced,_that.nextMonthPlan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intOrNull)  int? rating, @JsonKey(fromJson: textOrNull)  String? learnings, @JsonKey(fromJson: textOrNull)  String? challengesFaced, @JsonKey(fromJson: textOrNull)  String? nextMonthPlan)  $default,) {final _that = this;
switch (_that) {
case _ReviewAnswersDto():
return $default(_that.rating,_that.learnings,_that.challengesFaced,_that.nextMonthPlan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: intOrNull)  int? rating, @JsonKey(fromJson: textOrNull)  String? learnings, @JsonKey(fromJson: textOrNull)  String? challengesFaced, @JsonKey(fromJson: textOrNull)  String? nextMonthPlan)?  $default,) {final _that = this;
switch (_that) {
case _ReviewAnswersDto() when $default != null:
return $default(_that.rating,_that.learnings,_that.challengesFaced,_that.nextMonthPlan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewAnswersDto extends ReviewAnswersDto {
  const _ReviewAnswersDto({@JsonKey(fromJson: intOrNull) this.rating, @JsonKey(fromJson: textOrNull) this.learnings, @JsonKey(fromJson: textOrNull) this.challengesFaced, @JsonKey(fromJson: textOrNull) this.nextMonthPlan}): super._();
  factory _ReviewAnswersDto.fromJson(Map<String, dynamic> json) => _$ReviewAnswersDtoFromJson(json);

@override@JsonKey(fromJson: intOrNull) final  int? rating;
@override@JsonKey(fromJson: textOrNull) final  String? learnings;
@override@JsonKey(fromJson: textOrNull) final  String? challengesFaced;
@override@JsonKey(fromJson: textOrNull) final  String? nextMonthPlan;

/// Create a copy of ReviewAnswersDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewAnswersDtoCopyWith<_ReviewAnswersDto> get copyWith => __$ReviewAnswersDtoCopyWithImpl<_ReviewAnswersDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewAnswersDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewAnswersDto&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.learnings, learnings) || other.learnings == learnings)&&(identical(other.challengesFaced, challengesFaced) || other.challengesFaced == challengesFaced)&&(identical(other.nextMonthPlan, nextMonthPlan) || other.nextMonthPlan == nextMonthPlan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rating,learnings,challengesFaced,nextMonthPlan);
}

@override
String toString() {
    return 'ReviewAnswersDto(rating: $rating, learnings: $learnings, challengesFaced: $challengesFaced, nextMonthPlan: $nextMonthPlan)';
}


}

/// @nodoc
abstract mixin class _$ReviewAnswersDtoCopyWith<$Res> implements $ReviewAnswersDtoCopyWith<$Res> {
  factory _$ReviewAnswersDtoCopyWith(_ReviewAnswersDto value, $Res Function(_ReviewAnswersDto) _then) = __$ReviewAnswersDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: intOrNull) int? rating,@JsonKey(fromJson: textOrNull) String? learnings,@JsonKey(fromJson: textOrNull) String? challengesFaced,@JsonKey(fromJson: textOrNull) String? nextMonthPlan
});




}
/// @nodoc
class __$ReviewAnswersDtoCopyWithImpl<$Res>
    implements _$ReviewAnswersDtoCopyWith<$Res> {
  __$ReviewAnswersDtoCopyWithImpl(this._self, this._then);

  final _ReviewAnswersDto _self;
  final $Res Function(_ReviewAnswersDto) _then;

/// Create a copy of ReviewAnswersDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rating = freezed,Object? learnings = freezed,Object? challengesFaced = freezed,Object? nextMonthPlan = freezed,}) {
  return _then(_ReviewAnswersDto(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,learnings: freezed == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as String?,challengesFaced: freezed == challengesFaced ? _self.challengesFaced : challengesFaced // ignore: cast_nullable_to_non_nullable
as String?,nextMonthPlan: freezed == nextMonthPlan ? _self.nextMonthPlan : nextMonthPlan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
