// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_month_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewMonthDto {

 int get year; int get month;@JsonKey(fromJson: tryParseDay) DateTime? get opensOn;@JsonKey(fromJson: tryParseDay) DateTime? get closesOn;@JsonKey(fromJson: isTrue) bool get windowOpen;/// `{id, status, review_note}`, or null.
 Map<String, dynamic>? get existingReview;@JsonKey(fromJson: intOrNull) int? get leaveDays;@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> get tasks;
/// Create a copy of ReviewMonthDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewMonthDtoCopyWith<ReviewMonthDto> get copyWith => _$ReviewMonthDtoCopyWithImpl<ReviewMonthDto>(this as ReviewMonthDto, _$identity);

  /// Serializes this ReviewMonthDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReviewMonthDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewMonthDto&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.opensOn, _this.opensOn) || other.opensOn == _this.opensOn)&&(identical(other.closesOn, _this.closesOn) || other.closesOn == _this.closesOn)&&(identical(other.windowOpen, _this.windowOpen) || other.windowOpen == _this.windowOpen)&&const DeepCollectionEquality().equals(other.existingReview, _this.existingReview)&&(identical(other.leaveDays, _this.leaveDays) || other.leaveDays == _this.leaveDays)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReviewMonthDto;
  return Object.hash(runtimeType,_this.year,_this.month,_this.opensOn,_this.closesOn,_this.windowOpen,const DeepCollectionEquality().hash(_this.existingReview),_this.leaveDays,const DeepCollectionEquality().hash(_this.tasks));
}

@override
String toString() {
  final _this = this as ReviewMonthDto;
  return 'ReviewMonthDto(year: ${_this.year}, month: ${_this.month}, opensOn: ${_this.opensOn}, closesOn: ${_this.closesOn}, windowOpen: ${_this.windowOpen}, existingReview: ${_this.existingReview}, leaveDays: ${_this.leaveDays}, tasks: ${_this.tasks})';
}


}

/// @nodoc
abstract mixin class $ReviewMonthDtoCopyWith<$Res>  {
  factory $ReviewMonthDtoCopyWith(ReviewMonthDto value, $Res Function(ReviewMonthDto) _then) = _$ReviewMonthDtoCopyWithImpl;
@useResult
$Res call({
 int year, int month,@JsonKey(fromJson: tryParseDay) DateTime? opensOn,@JsonKey(fromJson: tryParseDay) DateTime? closesOn,@JsonKey(fromJson: isTrue) bool windowOpen, Map<String, dynamic>? existingReview,@JsonKey(fromJson: intOrNull) int? leaveDays,@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> tasks
});




}
/// @nodoc
class _$ReviewMonthDtoCopyWithImpl<$Res>
    implements $ReviewMonthDtoCopyWith<$Res> {
  _$ReviewMonthDtoCopyWithImpl(this._self, this._then);

  final ReviewMonthDto _self;
  final $Res Function(ReviewMonthDto) _then;

/// Create a copy of ReviewMonthDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? opensOn = freezed,Object? closesOn = freezed,Object? windowOpen = null,Object? existingReview = freezed,Object? leaveDays = freezed,Object? tasks = null,}) {
  return _then(ReviewMonthDto(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,opensOn: freezed == opensOn ? _self.opensOn : opensOn // ignore: cast_nullable_to_non_nullable
as DateTime?,closesOn: freezed == closesOn ? _self.closesOn : closesOn // ignore: cast_nullable_to_non_nullable
as DateTime?,windowOpen: null == windowOpen ? _self.windowOpen : windowOpen // ignore: cast_nullable_to_non_nullable
as bool,existingReview: freezed == existingReview ? _self.existingReview : existingReview // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,leaveDays: freezed == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int?,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewMonthDto].
extension ReviewMonthDtoPatterns on ReviewMonthDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewMonthDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewMonthDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewMonthDto value)  $default,){
final _that = this;
switch (_that) {
case _ReviewMonthDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewMonthDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewMonthDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month, @JsonKey(fromJson: tryParseDay)  DateTime? opensOn, @JsonKey(fromJson: tryParseDay)  DateTime? closesOn, @JsonKey(fromJson: isTrue)  bool windowOpen,  Map<String, dynamic>? existingReview, @JsonKey(fromJson: intOrNull)  int? leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewMonthDto() when $default != null:
return $default(_that.year,_that.month,_that.opensOn,_that.closesOn,_that.windowOpen,_that.existingReview,_that.leaveDays,_that.tasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month, @JsonKey(fromJson: tryParseDay)  DateTime? opensOn, @JsonKey(fromJson: tryParseDay)  DateTime? closesOn, @JsonKey(fromJson: isTrue)  bool windowOpen,  Map<String, dynamic>? existingReview, @JsonKey(fromJson: intOrNull)  int? leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasks)  $default,) {final _that = this;
switch (_that) {
case _ReviewMonthDto():
return $default(_that.year,_that.month,_that.opensOn,_that.closesOn,_that.windowOpen,_that.existingReview,_that.leaveDays,_that.tasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month, @JsonKey(fromJson: tryParseDay)  DateTime? opensOn, @JsonKey(fromJson: tryParseDay)  DateTime? closesOn, @JsonKey(fromJson: isTrue)  bool windowOpen,  Map<String, dynamic>? existingReview, @JsonKey(fromJson: intOrNull)  int? leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasks)?  $default,) {final _that = this;
switch (_that) {
case _ReviewMonthDto() when $default != null:
return $default(_that.year,_that.month,_that.opensOn,_that.closesOn,_that.windowOpen,_that.existingReview,_that.leaveDays,_that.tasks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewMonthDto extends ReviewMonthDto {
  const _ReviewMonthDto({required this.year, required this.month, @JsonKey(fromJson: tryParseDay) this.opensOn, @JsonKey(fromJson: tryParseDay) this.closesOn, @JsonKey(fromJson: isTrue) this.windowOpen = false,  Map<String, dynamic>? existingReview, @JsonKey(fromJson: intOrNull) this.leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasks = const <Map<String, dynamic>>[]}): _existingReview = existingReview,_tasks = tasks,super._();
  factory _ReviewMonthDto.fromJson(Map<String, dynamic> json) => _$ReviewMonthDtoFromJson(json);

@override final  int year;
@override final  int month;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? opensOn;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? closesOn;
@override@JsonKey(fromJson: isTrue) final  bool windowOpen;
/// `{id, status, review_note}`, or null.
 final  Map<String, dynamic>? _existingReview;
/// `{id, status, review_note}`, or null.
@override Map<String, dynamic>? get existingReview {
  final value = _existingReview;
  if (value == null) return null;
  if (_existingReview is EqualUnmodifiableMapView) return _existingReview;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey(fromJson: intOrNull) final  int? leaveDays;
 final  List<Map<String, dynamic>> _tasks;
@override@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of ReviewMonthDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewMonthDtoCopyWith<_ReviewMonthDto> get copyWith => __$ReviewMonthDtoCopyWithImpl<_ReviewMonthDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewMonthDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewMonthDto&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.opensOn, opensOn) || other.opensOn == opensOn)&&(identical(other.closesOn, closesOn) || other.closesOn == closesOn)&&(identical(other.windowOpen, windowOpen) || other.windowOpen == windowOpen)&&const DeepCollectionEquality().equals(other.existingReview, _existingReview)&&(identical(other.leaveDays, leaveDays) || other.leaveDays == leaveDays)&&const DeepCollectionEquality().equals(other.tasks, _tasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,month,opensOn,closesOn,windowOpen,const DeepCollectionEquality().hash(_existingReview),leaveDays,const DeepCollectionEquality().hash(_tasks));
}

@override
String toString() {
    return 'ReviewMonthDto(year: $year, month: $month, opensOn: $opensOn, closesOn: $closesOn, windowOpen: $windowOpen, existingReview: $existingReview, leaveDays: $leaveDays, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class _$ReviewMonthDtoCopyWith<$Res> implements $ReviewMonthDtoCopyWith<$Res> {
  factory _$ReviewMonthDtoCopyWith(_ReviewMonthDto value, $Res Function(_ReviewMonthDto) _then) = __$ReviewMonthDtoCopyWithImpl;
@override @useResult
$Res call({
 int year, int month,@JsonKey(fromJson: tryParseDay) DateTime? opensOn,@JsonKey(fromJson: tryParseDay) DateTime? closesOn,@JsonKey(fromJson: isTrue) bool windowOpen, Map<String, dynamic>? existingReview,@JsonKey(fromJson: intOrNull) int? leaveDays,@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> tasks
});




}
/// @nodoc
class __$ReviewMonthDtoCopyWithImpl<$Res>
    implements _$ReviewMonthDtoCopyWith<$Res> {
  __$ReviewMonthDtoCopyWithImpl(this._self, this._then);

  final _ReviewMonthDto _self;
  final $Res Function(_ReviewMonthDto) _then;

/// Create a copy of ReviewMonthDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? opensOn = freezed,Object? closesOn = freezed,Object? windowOpen = null,Object? existingReview = freezed,Object? leaveDays = freezed,Object? tasks = null,}) {
  return _then(_ReviewMonthDto(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,opensOn: freezed == opensOn ? _self.opensOn : opensOn // ignore: cast_nullable_to_non_nullable
as DateTime?,closesOn: freezed == closesOn ? _self.closesOn : closesOn // ignore: cast_nullable_to_non_nullable
as DateTime?,windowOpen: null == windowOpen ? _self.windowOpen : windowOpen // ignore: cast_nullable_to_non_nullable
as bool,existingReview: freezed == existingReview ? _self._existingReview : existingReview // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,leaveDays: freezed == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int?,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}


}

// dart format on
