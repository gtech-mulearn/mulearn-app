// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_rank_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternRankDto {

 int get rank;@JsonKey(fromJson: intOrNull) int? get karma;
/// Create a copy of InternRankDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternRankDtoCopyWith<InternRankDto> get copyWith => _$InternRankDtoCopyWithImpl<InternRankDto>(this as InternRankDto, _$identity);

  /// Serializes this InternRankDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternRankDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternRankDto&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.karma, _this.karma) || other.karma == _this.karma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternRankDto;
  return Object.hash(runtimeType,_this.rank,_this.karma);
}

@override
String toString() {
  final _this = this as InternRankDto;
  return 'InternRankDto(rank: ${_this.rank}, karma: ${_this.karma})';
}


}

/// @nodoc
abstract mixin class $InternRankDtoCopyWith<$Res>  {
  factory $InternRankDtoCopyWith(InternRankDto value, $Res Function(InternRankDto) _then) = _$InternRankDtoCopyWithImpl;
@useResult
$Res call({
 int rank,@JsonKey(fromJson: intOrNull) int? karma
});




}
/// @nodoc
class _$InternRankDtoCopyWithImpl<$Res>
    implements $InternRankDtoCopyWith<$Res> {
  _$InternRankDtoCopyWithImpl(this._self, this._then);

  final InternRankDto _self;
  final $Res Function(InternRankDto) _then;

/// Create a copy of InternRankDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? karma = freezed,}) {
  return _then(InternRankDto(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InternRankDto].
extension InternRankDtoPatterns on InternRankDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternRankDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternRankDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternRankDto value)  $default,){
final _that = this;
switch (_that) {
case _InternRankDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternRankDto value)?  $default,){
final _that = this;
switch (_that) {
case _InternRankDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank, @JsonKey(fromJson: intOrNull)  int? karma)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternRankDto() when $default != null:
return $default(_that.rank,_that.karma);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank, @JsonKey(fromJson: intOrNull)  int? karma)  $default,) {final _that = this;
switch (_that) {
case _InternRankDto():
return $default(_that.rank,_that.karma);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank, @JsonKey(fromJson: intOrNull)  int? karma)?  $default,) {final _that = this;
switch (_that) {
case _InternRankDto() when $default != null:
return $default(_that.rank,_that.karma);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternRankDto extends InternRankDto {
  const _InternRankDto({required this.rank, @JsonKey(fromJson: intOrNull) this.karma}): super._();
  factory _InternRankDto.fromJson(Map<String, dynamic> json) => _$InternRankDtoFromJson(json);

@override final  int rank;
@override@JsonKey(fromJson: intOrNull) final  int? karma;

/// Create a copy of InternRankDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternRankDtoCopyWith<_InternRankDto> get copyWith => __$InternRankDtoCopyWithImpl<_InternRankDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternRankDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternRankDto&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.karma, karma) || other.karma == karma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rank,karma);
}

@override
String toString() {
    return 'InternRankDto(rank: $rank, karma: $karma)';
}


}

/// @nodoc
abstract mixin class _$InternRankDtoCopyWith<$Res> implements $InternRankDtoCopyWith<$Res> {
  factory _$InternRankDtoCopyWith(_InternRankDto value, $Res Function(_InternRankDto) _then) = __$InternRankDtoCopyWithImpl;
@override @useResult
$Res call({
 int rank,@JsonKey(fromJson: intOrNull) int? karma
});




}
/// @nodoc
class __$InternRankDtoCopyWithImpl<$Res>
    implements _$InternRankDtoCopyWith<$Res> {
  __$InternRankDtoCopyWithImpl(this._self, this._then);

  final _InternRankDto _self;
  final $Res Function(_InternRankDto) _then;

/// Create a copy of InternRankDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? karma = freezed,}) {
  return _then(_InternRankDto(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
