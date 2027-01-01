// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_text.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewText {

 MonthRating? get rating; String get learnings; String get challenges; String get nextMonthPlan; String get ownWords; String get blockers; String get suggestions;
/// Create a copy of ReviewText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewTextCopyWith<ReviewText> get copyWith => _$ReviewTextCopyWithImpl<ReviewText>(this as ReviewText, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewText&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.learnings, _this.learnings) || other.learnings == _this.learnings)&&(identical(other.challenges, _this.challenges) || other.challenges == _this.challenges)&&(identical(other.nextMonthPlan, _this.nextMonthPlan) || other.nextMonthPlan == _this.nextMonthPlan)&&(identical(other.ownWords, _this.ownWords) || other.ownWords == _this.ownWords)&&(identical(other.blockers, _this.blockers) || other.blockers == _this.blockers)&&(identical(other.suggestions, _this.suggestions) || other.suggestions == _this.suggestions));
}


@override
int get hashCode {
  final _this = this as ReviewText;
  return Object.hash(runtimeType,_this.rating,_this.learnings,_this.challenges,_this.nextMonthPlan,_this.ownWords,_this.blockers,_this.suggestions);
}

@override
String toString() {
  final _this = this as ReviewText;
  return 'ReviewText(rating: ${_this.rating}, learnings: ${_this.learnings}, challenges: ${_this.challenges}, nextMonthPlan: ${_this.nextMonthPlan}, ownWords: ${_this.ownWords}, blockers: ${_this.blockers}, suggestions: ${_this.suggestions})';
}


}

/// @nodoc
abstract mixin class $ReviewTextCopyWith<$Res>  {
  factory $ReviewTextCopyWith(ReviewText value, $Res Function(ReviewText) _then) = _$ReviewTextCopyWithImpl;
@useResult
$Res call({
 MonthRating? rating, String learnings, String challenges, String nextMonthPlan, String ownWords, String blockers, String suggestions
});




}
/// @nodoc
class _$ReviewTextCopyWithImpl<$Res>
    implements $ReviewTextCopyWith<$Res> {
  _$ReviewTextCopyWithImpl(this._self, this._then);

  final ReviewText _self;
  final $Res Function(ReviewText) _then;

/// Create a copy of ReviewText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rating = freezed,Object? learnings = null,Object? challenges = null,Object? nextMonthPlan = null,Object? ownWords = null,Object? blockers = null,Object? suggestions = null,}) {
  return _then(ReviewText(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as MonthRating?,learnings: null == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as String,challenges: null == challenges ? _self.challenges : challenges // ignore: cast_nullable_to_non_nullable
as String,nextMonthPlan: null == nextMonthPlan ? _self.nextMonthPlan : nextMonthPlan // ignore: cast_nullable_to_non_nullable
as String,ownWords: null == ownWords ? _self.ownWords : ownWords // ignore: cast_nullable_to_non_nullable
as String,blockers: null == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String,suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewText].
extension ReviewTextPatterns on ReviewText {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewText value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewText() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewText value)  $default,){
final _that = this;
switch (_that) {
case _ReviewText():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewText value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewText() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MonthRating? rating,  String learnings,  String challenges,  String nextMonthPlan,  String ownWords,  String blockers,  String suggestions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewText() when $default != null:
return $default(_that.rating,_that.learnings,_that.challenges,_that.nextMonthPlan,_that.ownWords,_that.blockers,_that.suggestions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MonthRating? rating,  String learnings,  String challenges,  String nextMonthPlan,  String ownWords,  String blockers,  String suggestions)  $default,) {final _that = this;
switch (_that) {
case _ReviewText():
return $default(_that.rating,_that.learnings,_that.challenges,_that.nextMonthPlan,_that.ownWords,_that.blockers,_that.suggestions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MonthRating? rating,  String learnings,  String challenges,  String nextMonthPlan,  String ownWords,  String blockers,  String suggestions)?  $default,) {final _that = this;
switch (_that) {
case _ReviewText() when $default != null:
return $default(_that.rating,_that.learnings,_that.challenges,_that.nextMonthPlan,_that.ownWords,_that.blockers,_that.suggestions);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewText extends ReviewText {
  const _ReviewText({this.rating, this.learnings = '', this.challenges = '', this.nextMonthPlan = '', this.ownWords = '', this.blockers = '', this.suggestions = ''}): super._();
  

@override final  MonthRating? rating;
@override@JsonKey() final  String learnings;
@override@JsonKey() final  String challenges;
@override@JsonKey() final  String nextMonthPlan;
@override@JsonKey() final  String ownWords;
@override@JsonKey() final  String blockers;
@override@JsonKey() final  String suggestions;

/// Create a copy of ReviewText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewTextCopyWith<_ReviewText> get copyWith => __$ReviewTextCopyWithImpl<_ReviewText>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewText&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.learnings, learnings) || other.learnings == learnings)&&(identical(other.challenges, challenges) || other.challenges == challenges)&&(identical(other.nextMonthPlan, nextMonthPlan) || other.nextMonthPlan == nextMonthPlan)&&(identical(other.ownWords, ownWords) || other.ownWords == ownWords)&&(identical(other.blockers, blockers) || other.blockers == blockers)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rating,learnings,challenges,nextMonthPlan,ownWords,blockers,suggestions);
}

@override
String toString() {
    return 'ReviewText(rating: $rating, learnings: $learnings, challenges: $challenges, nextMonthPlan: $nextMonthPlan, ownWords: $ownWords, blockers: $blockers, suggestions: $suggestions)';
}


}

/// @nodoc
abstract mixin class _$ReviewTextCopyWith<$Res> implements $ReviewTextCopyWith<$Res> {
  factory _$ReviewTextCopyWith(_ReviewText value, $Res Function(_ReviewText) _then) = __$ReviewTextCopyWithImpl;
@override @useResult
$Res call({
 MonthRating? rating, String learnings, String challenges, String nextMonthPlan, String ownWords, String blockers, String suggestions
});




}
/// @nodoc
class __$ReviewTextCopyWithImpl<$Res>
    implements _$ReviewTextCopyWith<$Res> {
  __$ReviewTextCopyWithImpl(this._self, this._then);

  final _ReviewText _self;
  final $Res Function(_ReviewText) _then;

/// Create a copy of ReviewText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rating = freezed,Object? learnings = null,Object? challenges = null,Object? nextMonthPlan = null,Object? ownWords = null,Object? blockers = null,Object? suggestions = null,}) {
  return _then(_ReviewText(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as MonthRating?,learnings: null == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as String,challenges: null == challenges ? _self.challenges : challenges // ignore: cast_nullable_to_non_nullable
as String,nextMonthPlan: null == nextMonthPlan ? _self.nextMonthPlan : nextMonthPlan // ignore: cast_nullable_to_non_nullable
as String,ownWords: null == ownWords ? _self.ownWords : ownWords // ignore: cast_nullable_to_non_nullable
as String,blockers: null == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String,suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
