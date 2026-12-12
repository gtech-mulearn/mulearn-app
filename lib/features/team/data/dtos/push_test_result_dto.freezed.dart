// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_test_result_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushTestResultDto {

 int get sent; int get failed; int get deferred; int get retryAfter;
/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushTestResultDtoCopyWith<PushTestResultDto> get copyWith => _$PushTestResultDtoCopyWithImpl<PushTestResultDto>(this as PushTestResultDto, _$identity);

  /// Serializes this PushTestResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushTestResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushTestResultDto&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.deferred, _this.deferred) || other.deferred == _this.deferred)&&(identical(other.retryAfter, _this.retryAfter) || other.retryAfter == _this.retryAfter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushTestResultDto;
  return Object.hash(runtimeType,_this.sent,_this.failed,_this.deferred,_this.retryAfter);
}

@override
String toString() {
  final _this = this as PushTestResultDto;
  return 'PushTestResultDto(sent: ${_this.sent}, failed: ${_this.failed}, deferred: ${_this.deferred}, retryAfter: ${_this.retryAfter})';
}


}

/// @nodoc
abstract mixin class $PushTestResultDtoCopyWith<$Res>  {
  factory $PushTestResultDtoCopyWith(PushTestResultDto value, $Res Function(PushTestResultDto) _then) = _$PushTestResultDtoCopyWithImpl;
@useResult
$Res call({
 int sent, int failed, int deferred, int retryAfter
});




}
/// @nodoc
class _$PushTestResultDtoCopyWithImpl<$Res>
    implements $PushTestResultDtoCopyWith<$Res> {
  _$PushTestResultDtoCopyWithImpl(this._self, this._then);

  final PushTestResultDto _self;
  final $Res Function(PushTestResultDto) _then;

/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sent = null,Object? failed = null,Object? deferred = null,Object? retryAfter = null,}) {
  return _then(PushTestResultDto(
sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,deferred: null == deferred ? _self.deferred : deferred // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushTestResultDto].
extension PushTestResultDtoPatterns on PushTestResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushTestResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushTestResultDto value)  $default,){
final _that = this;
switch (_that) {
case _PushTestResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushTestResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sent,  int failed,  int deferred,  int retryAfter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sent,  int failed,  int deferred,  int retryAfter)  $default,) {final _that = this;
switch (_that) {
case _PushTestResultDto():
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sent,  int failed,  int deferred,  int retryAfter)?  $default,) {final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushTestResultDto extends PushTestResultDto {
  const _PushTestResultDto({this.sent = 0, this.failed = 0, this.deferred = 0, this.retryAfter = 0}): super._();
  factory _PushTestResultDto.fromJson(Map<String, dynamic> json) => _$PushTestResultDtoFromJson(json);

@override@JsonKey() final  int sent;
@override@JsonKey() final  int failed;
@override@JsonKey() final  int deferred;
@override@JsonKey() final  int retryAfter;

/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushTestResultDtoCopyWith<_PushTestResultDto> get copyWith => __$PushTestResultDtoCopyWithImpl<_PushTestResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushTestResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushTestResultDto&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.deferred, deferred) || other.deferred == deferred)&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sent,failed,deferred,retryAfter);
}

@override
String toString() {
    return 'PushTestResultDto(sent: $sent, failed: $failed, deferred: $deferred, retryAfter: $retryAfter)';
}


}

/// @nodoc
abstract mixin class _$PushTestResultDtoCopyWith<$Res> implements $PushTestResultDtoCopyWith<$Res> {
  factory _$PushTestResultDtoCopyWith(_PushTestResultDto value, $Res Function(_PushTestResultDto) _then) = __$PushTestResultDtoCopyWithImpl;
@override @useResult
$Res call({
 int sent, int failed, int deferred, int retryAfter
});




}
/// @nodoc
class __$PushTestResultDtoCopyWithImpl<$Res>
    implements _$PushTestResultDtoCopyWith<$Res> {
  __$PushTestResultDtoCopyWithImpl(this._self, this._then);

  final _PushTestResultDto _self;
  final $Res Function(_PushTestResultDto) _then;

/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sent = null,Object? failed = null,Object? deferred = null,Object? retryAfter = null,}) {
  return _then(_PushTestResultDto(
sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,deferred: null == deferred ? _self.deferred : deferred // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
