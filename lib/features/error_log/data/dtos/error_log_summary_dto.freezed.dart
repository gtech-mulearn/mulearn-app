// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_log_summary_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ErrorLogSummaryDto {

 num get affectedUsers;
/// Create a copy of ErrorLogSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorLogSummaryDtoCopyWith<ErrorLogSummaryDto> get copyWith => _$ErrorLogSummaryDtoCopyWithImpl<ErrorLogSummaryDto>(this as ErrorLogSummaryDto, _$identity);

  /// Serializes this ErrorLogSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ErrorLogSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorLogSummaryDto&&(identical(other.affectedUsers, _this.affectedUsers) || other.affectedUsers == _this.affectedUsers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ErrorLogSummaryDto;
  return Object.hash(runtimeType,_this.affectedUsers);
}

@override
String toString() {
  final _this = this as ErrorLogSummaryDto;
  return 'ErrorLogSummaryDto(affectedUsers: ${_this.affectedUsers})';
}


}

/// @nodoc
abstract mixin class $ErrorLogSummaryDtoCopyWith<$Res>  {
  factory $ErrorLogSummaryDtoCopyWith(ErrorLogSummaryDto value, $Res Function(ErrorLogSummaryDto) _then) = _$ErrorLogSummaryDtoCopyWithImpl;
@useResult
$Res call({
 num affectedUsers
});




}
/// @nodoc
class _$ErrorLogSummaryDtoCopyWithImpl<$Res>
    implements $ErrorLogSummaryDtoCopyWith<$Res> {
  _$ErrorLogSummaryDtoCopyWithImpl(this._self, this._then);

  final ErrorLogSummaryDto _self;
  final $Res Function(ErrorLogSummaryDto) _then;

/// Create a copy of ErrorLogSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? affectedUsers = null,}) {
  return _then(ErrorLogSummaryDto(
affectedUsers: null == affectedUsers ? _self.affectedUsers : affectedUsers // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorLogSummaryDto].
extension ErrorLogSummaryDtoPatterns on ErrorLogSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorLogSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorLogSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorLogSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _ErrorLogSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorLogSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorLogSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num affectedUsers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorLogSummaryDto() when $default != null:
return $default(_that.affectedUsers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num affectedUsers)  $default,) {final _that = this;
switch (_that) {
case _ErrorLogSummaryDto():
return $default(_that.affectedUsers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num affectedUsers)?  $default,) {final _that = this;
switch (_that) {
case _ErrorLogSummaryDto() when $default != null:
return $default(_that.affectedUsers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ErrorLogSummaryDto extends ErrorLogSummaryDto {
  const _ErrorLogSummaryDto({this.affectedUsers = 0}): super._();
  factory _ErrorLogSummaryDto.fromJson(Map<String, dynamic> json) => _$ErrorLogSummaryDtoFromJson(json);

@override@JsonKey() final  num affectedUsers;

/// Create a copy of ErrorLogSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorLogSummaryDtoCopyWith<_ErrorLogSummaryDto> get copyWith => __$ErrorLogSummaryDtoCopyWithImpl<_ErrorLogSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ErrorLogSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorLogSummaryDto&&(identical(other.affectedUsers, affectedUsers) || other.affectedUsers == affectedUsers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,affectedUsers);
}

@override
String toString() {
    return 'ErrorLogSummaryDto(affectedUsers: $affectedUsers)';
}


}

/// @nodoc
abstract mixin class _$ErrorLogSummaryDtoCopyWith<$Res> implements $ErrorLogSummaryDtoCopyWith<$Res> {
  factory _$ErrorLogSummaryDtoCopyWith(_ErrorLogSummaryDto value, $Res Function(_ErrorLogSummaryDto) _then) = __$ErrorLogSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 num affectedUsers
});




}
/// @nodoc
class __$ErrorLogSummaryDtoCopyWithImpl<$Res>
    implements _$ErrorLogSummaryDtoCopyWith<$Res> {
  __$ErrorLogSummaryDtoCopyWithImpl(this._self, this._then);

  final _ErrorLogSummaryDto _self;
  final $Res Function(_ErrorLogSummaryDto) _then;

/// Create a copy of ErrorLogSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? affectedUsers = null,}) {
  return _then(_ErrorLogSummaryDto(
affectedUsers: null == affectedUsers ? _self.affectedUsers : affectedUsers // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

// dart format on
