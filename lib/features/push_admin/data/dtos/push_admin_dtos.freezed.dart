// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_admin_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushGlobalConfigDto {

 bool get killSwitch; int get dailyCap; int get engagementDailyCap; int get maxPerMinute; int get defaultQuietStart; int get defaultQuietEnd; String get defaultTimezone; int get nudgeWindowStart; int get nudgeWindowEnd;
/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushGlobalConfigDtoCopyWith<PushGlobalConfigDto> get copyWith => _$PushGlobalConfigDtoCopyWithImpl<PushGlobalConfigDto>(this as PushGlobalConfigDto, _$identity);

  /// Serializes this PushGlobalConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushGlobalConfigDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushGlobalConfigDto&&(identical(other.killSwitch, _this.killSwitch) || other.killSwitch == _this.killSwitch)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap)&&(identical(other.engagementDailyCap, _this.engagementDailyCap) || other.engagementDailyCap == _this.engagementDailyCap)&&(identical(other.maxPerMinute, _this.maxPerMinute) || other.maxPerMinute == _this.maxPerMinute)&&(identical(other.defaultQuietStart, _this.defaultQuietStart) || other.defaultQuietStart == _this.defaultQuietStart)&&(identical(other.defaultQuietEnd, _this.defaultQuietEnd) || other.defaultQuietEnd == _this.defaultQuietEnd)&&(identical(other.defaultTimezone, _this.defaultTimezone) || other.defaultTimezone == _this.defaultTimezone)&&(identical(other.nudgeWindowStart, _this.nudgeWindowStart) || other.nudgeWindowStart == _this.nudgeWindowStart)&&(identical(other.nudgeWindowEnd, _this.nudgeWindowEnd) || other.nudgeWindowEnd == _this.nudgeWindowEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushGlobalConfigDto;
  return Object.hash(runtimeType,_this.killSwitch,_this.dailyCap,_this.engagementDailyCap,_this.maxPerMinute,_this.defaultQuietStart,_this.defaultQuietEnd,_this.defaultTimezone,_this.nudgeWindowStart,_this.nudgeWindowEnd);
}

@override
String toString() {
  final _this = this as PushGlobalConfigDto;
  return 'PushGlobalConfigDto(killSwitch: ${_this.killSwitch}, dailyCap: ${_this.dailyCap}, engagementDailyCap: ${_this.engagementDailyCap}, maxPerMinute: ${_this.maxPerMinute}, defaultQuietStart: ${_this.defaultQuietStart}, defaultQuietEnd: ${_this.defaultQuietEnd}, defaultTimezone: ${_this.defaultTimezone}, nudgeWindowStart: ${_this.nudgeWindowStart}, nudgeWindowEnd: ${_this.nudgeWindowEnd})';
}


}

/// @nodoc
abstract mixin class $PushGlobalConfigDtoCopyWith<$Res>  {
  factory $PushGlobalConfigDtoCopyWith(PushGlobalConfigDto value, $Res Function(PushGlobalConfigDto) _then) = _$PushGlobalConfigDtoCopyWithImpl;
@useResult
$Res call({
 bool killSwitch, int dailyCap, int engagementDailyCap, int maxPerMinute, int defaultQuietStart, int defaultQuietEnd, String defaultTimezone, int nudgeWindowStart, int nudgeWindowEnd
});




}
/// @nodoc
class _$PushGlobalConfigDtoCopyWithImpl<$Res>
    implements $PushGlobalConfigDtoCopyWith<$Res> {
  _$PushGlobalConfigDtoCopyWithImpl(this._self, this._then);

  final PushGlobalConfigDto _self;
  final $Res Function(PushGlobalConfigDto) _then;

/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? killSwitch = null,Object? dailyCap = null,Object? engagementDailyCap = null,Object? maxPerMinute = null,Object? defaultQuietStart = null,Object? defaultQuietEnd = null,Object? defaultTimezone = null,Object? nudgeWindowStart = null,Object? nudgeWindowEnd = null,}) {
  return _then(PushGlobalConfigDto(
killSwitch: null == killSwitch ? _self.killSwitch : killSwitch // ignore: cast_nullable_to_non_nullable
as bool,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,engagementDailyCap: null == engagementDailyCap ? _self.engagementDailyCap : engagementDailyCap // ignore: cast_nullable_to_non_nullable
as int,maxPerMinute: null == maxPerMinute ? _self.maxPerMinute : maxPerMinute // ignore: cast_nullable_to_non_nullable
as int,defaultQuietStart: null == defaultQuietStart ? _self.defaultQuietStart : defaultQuietStart // ignore: cast_nullable_to_non_nullable
as int,defaultQuietEnd: null == defaultQuietEnd ? _self.defaultQuietEnd : defaultQuietEnd // ignore: cast_nullable_to_non_nullable
as int,defaultTimezone: null == defaultTimezone ? _self.defaultTimezone : defaultTimezone // ignore: cast_nullable_to_non_nullable
as String,nudgeWindowStart: null == nudgeWindowStart ? _self.nudgeWindowStart : nudgeWindowStart // ignore: cast_nullable_to_non_nullable
as int,nudgeWindowEnd: null == nudgeWindowEnd ? _self.nudgeWindowEnd : nudgeWindowEnd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushGlobalConfigDto].
extension PushGlobalConfigDtoPatterns on PushGlobalConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushGlobalConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushGlobalConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _PushGlobalConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushGlobalConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool killSwitch,  int dailyCap,  int engagementDailyCap,  int maxPerMinute,  int defaultQuietStart,  int defaultQuietEnd,  String defaultTimezone,  int nudgeWindowStart,  int nudgeWindowEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool killSwitch,  int dailyCap,  int engagementDailyCap,  int maxPerMinute,  int defaultQuietStart,  int defaultQuietEnd,  String defaultTimezone,  int nudgeWindowStart,  int nudgeWindowEnd)  $default,) {final _that = this;
switch (_that) {
case _PushGlobalConfigDto():
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool killSwitch,  int dailyCap,  int engagementDailyCap,  int maxPerMinute,  int defaultQuietStart,  int defaultQuietEnd,  String defaultTimezone,  int nudgeWindowStart,  int nudgeWindowEnd)?  $default,) {final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushGlobalConfigDto extends PushGlobalConfigDto {
  const _PushGlobalConfigDto({this.killSwitch = false, this.dailyCap = 6, this.engagementDailyCap = 1, this.maxPerMinute = 6000, this.defaultQuietStart = 22, this.defaultQuietEnd = 8, this.defaultTimezone = 'Asia/Kolkata', this.nudgeWindowStart = 10, this.nudgeWindowEnd = 20}): super._();
  factory _PushGlobalConfigDto.fromJson(Map<String, dynamic> json) => _$PushGlobalConfigDtoFromJson(json);

@override@JsonKey() final  bool killSwitch;
@override@JsonKey() final  int dailyCap;
@override@JsonKey() final  int engagementDailyCap;
@override@JsonKey() final  int maxPerMinute;
@override@JsonKey() final  int defaultQuietStart;
@override@JsonKey() final  int defaultQuietEnd;
@override@JsonKey() final  String defaultTimezone;
@override@JsonKey() final  int nudgeWindowStart;
@override@JsonKey() final  int nudgeWindowEnd;

/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushGlobalConfigDtoCopyWith<_PushGlobalConfigDto> get copyWith => __$PushGlobalConfigDtoCopyWithImpl<_PushGlobalConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushGlobalConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushGlobalConfigDto&&(identical(other.killSwitch, killSwitch) || other.killSwitch == killSwitch)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap)&&(identical(other.engagementDailyCap, engagementDailyCap) || other.engagementDailyCap == engagementDailyCap)&&(identical(other.maxPerMinute, maxPerMinute) || other.maxPerMinute == maxPerMinute)&&(identical(other.defaultQuietStart, defaultQuietStart) || other.defaultQuietStart == defaultQuietStart)&&(identical(other.defaultQuietEnd, defaultQuietEnd) || other.defaultQuietEnd == defaultQuietEnd)&&(identical(other.defaultTimezone, defaultTimezone) || other.defaultTimezone == defaultTimezone)&&(identical(other.nudgeWindowStart, nudgeWindowStart) || other.nudgeWindowStart == nudgeWindowStart)&&(identical(other.nudgeWindowEnd, nudgeWindowEnd) || other.nudgeWindowEnd == nudgeWindowEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,killSwitch,dailyCap,engagementDailyCap,maxPerMinute,defaultQuietStart,defaultQuietEnd,defaultTimezone,nudgeWindowStart,nudgeWindowEnd);
}

@override
String toString() {
    return 'PushGlobalConfigDto(killSwitch: $killSwitch, dailyCap: $dailyCap, engagementDailyCap: $engagementDailyCap, maxPerMinute: $maxPerMinute, defaultQuietStart: $defaultQuietStart, defaultQuietEnd: $defaultQuietEnd, defaultTimezone: $defaultTimezone, nudgeWindowStart: $nudgeWindowStart, nudgeWindowEnd: $nudgeWindowEnd)';
}


}

/// @nodoc
abstract mixin class _$PushGlobalConfigDtoCopyWith<$Res> implements $PushGlobalConfigDtoCopyWith<$Res> {
  factory _$PushGlobalConfigDtoCopyWith(_PushGlobalConfigDto value, $Res Function(_PushGlobalConfigDto) _then) = __$PushGlobalConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 bool killSwitch, int dailyCap, int engagementDailyCap, int maxPerMinute, int defaultQuietStart, int defaultQuietEnd, String defaultTimezone, int nudgeWindowStart, int nudgeWindowEnd
});




}
/// @nodoc
class __$PushGlobalConfigDtoCopyWithImpl<$Res>
    implements _$PushGlobalConfigDtoCopyWith<$Res> {
  __$PushGlobalConfigDtoCopyWithImpl(this._self, this._then);

  final _PushGlobalConfigDto _self;
  final $Res Function(_PushGlobalConfigDto) _then;

/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? killSwitch = null,Object? dailyCap = null,Object? engagementDailyCap = null,Object? maxPerMinute = null,Object? defaultQuietStart = null,Object? defaultQuietEnd = null,Object? defaultTimezone = null,Object? nudgeWindowStart = null,Object? nudgeWindowEnd = null,}) {
  return _then(_PushGlobalConfigDto(
killSwitch: null == killSwitch ? _self.killSwitch : killSwitch // ignore: cast_nullable_to_non_nullable
as bool,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,engagementDailyCap: null == engagementDailyCap ? _self.engagementDailyCap : engagementDailyCap // ignore: cast_nullable_to_non_nullable
as int,maxPerMinute: null == maxPerMinute ? _self.maxPerMinute : maxPerMinute // ignore: cast_nullable_to_non_nullable
as int,defaultQuietStart: null == defaultQuietStart ? _self.defaultQuietStart : defaultQuietStart // ignore: cast_nullable_to_non_nullable
as int,defaultQuietEnd: null == defaultQuietEnd ? _self.defaultQuietEnd : defaultQuietEnd // ignore: cast_nullable_to_non_nullable
as int,defaultTimezone: null == defaultTimezone ? _self.defaultTimezone : defaultTimezone // ignore: cast_nullable_to_non_nullable
as String,nudgeWindowStart: null == nudgeWindowStart ? _self.nudgeWindowStart : nudgeWindowStart // ignore: cast_nullable_to_non_nullable
as int,nudgeWindowEnd: null == nudgeWindowEnd ? _self.nudgeWindowEnd : nudgeWindowEnd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
