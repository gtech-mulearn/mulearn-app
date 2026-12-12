// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushStatsRowDto {

 String get source; String get kind; String get status; int get n; int get opened;
/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsRowDtoCopyWith<PushStatsRowDto> get copyWith => _$PushStatsRowDtoCopyWithImpl<PushStatsRowDto>(this as PushStatsRowDto, _$identity);

  /// Serializes this PushStatsRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushStatsRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStatsRowDto&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.opened, _this.opened) || other.opened == _this.opened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushStatsRowDto;
  return Object.hash(runtimeType,_this.source,_this.kind,_this.status,_this.n,_this.opened);
}

@override
String toString() {
  final _this = this as PushStatsRowDto;
  return 'PushStatsRowDto(source: ${_this.source}, kind: ${_this.kind}, status: ${_this.status}, n: ${_this.n}, opened: ${_this.opened})';
}


}

/// @nodoc
abstract mixin class $PushStatsRowDtoCopyWith<$Res>  {
  factory $PushStatsRowDtoCopyWith(PushStatsRowDto value, $Res Function(PushStatsRowDto) _then) = _$PushStatsRowDtoCopyWithImpl;
@useResult
$Res call({
 String source, String kind, String status, int n, int opened
});




}
/// @nodoc
class _$PushStatsRowDtoCopyWithImpl<$Res>
    implements $PushStatsRowDtoCopyWith<$Res> {
  _$PushStatsRowDtoCopyWithImpl(this._self, this._then);

  final PushStatsRowDto _self;
  final $Res Function(PushStatsRowDto) _then;

/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? n = null,Object? opened = null,}) {
  return _then(PushStatsRowDto(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStatsRowDto].
extension PushStatsRowDtoPatterns on PushStatsRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStatsRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStatsRowDto value)  $default,){
final _that = this;
switch (_that) {
case _PushStatsRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStatsRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int n,  int opened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.n,_that.opened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int n,  int opened)  $default,) {final _that = this;
switch (_that) {
case _PushStatsRowDto():
return $default(_that.source,_that.kind,_that.status,_that.n,_that.opened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String kind,  String status,  int n,  int opened)?  $default,) {final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.n,_that.opened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushStatsRowDto extends PushStatsRowDto {
  const _PushStatsRowDto({required this.source, required this.kind, required this.status, this.n = 0, this.opened = 0}): super._();
  factory _PushStatsRowDto.fromJson(Map<String, dynamic> json) => _$PushStatsRowDtoFromJson(json);

@override final  String source;
@override final  String kind;
@override final  String status;
@override@JsonKey() final  int n;
@override@JsonKey() final  int opened;

/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsRowDtoCopyWith<_PushStatsRowDto> get copyWith => __$PushStatsRowDtoCopyWithImpl<_PushStatsRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushStatsRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStatsRowDto&&(identical(other.source, source) || other.source == source)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.n, n) || other.n == n)&&(identical(other.opened, opened) || other.opened == opened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,kind,status,n,opened);
}

@override
String toString() {
    return 'PushStatsRowDto(source: $source, kind: $kind, status: $status, n: $n, opened: $opened)';
}


}

/// @nodoc
abstract mixin class _$PushStatsRowDtoCopyWith<$Res> implements $PushStatsRowDtoCopyWith<$Res> {
  factory _$PushStatsRowDtoCopyWith(_PushStatsRowDto value, $Res Function(_PushStatsRowDto) _then) = __$PushStatsRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String source, String kind, String status, int n, int opened
});




}
/// @nodoc
class __$PushStatsRowDtoCopyWithImpl<$Res>
    implements _$PushStatsRowDtoCopyWith<$Res> {
  __$PushStatsRowDtoCopyWithImpl(this._self, this._then);

  final _PushStatsRowDto _self;
  final $Res Function(_PushStatsRowDto) _then;

/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? n = null,Object? opened = null,}) {
  return _then(_PushStatsRowDto(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
