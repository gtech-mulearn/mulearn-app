// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_rank.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternRank {

/// Their place, from 1.
 int get rank;/// What they earned as an intern, in earlier teams too.
 int get karma;
/// Create a copy of InternRank
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternRankCopyWith<InternRank> get copyWith => _$InternRankCopyWithImpl<InternRank>(this as InternRank, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InternRank;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternRank&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.karma, _this.karma) || other.karma == _this.karma));
}


@override
int get hashCode {
  final _this = this as InternRank;
  return Object.hash(runtimeType,_this.rank,_this.karma);
}

@override
String toString() {
  final _this = this as InternRank;
  return 'InternRank(rank: ${_this.rank}, karma: ${_this.karma})';
}


}

/// @nodoc
abstract mixin class $InternRankCopyWith<$Res>  {
  factory $InternRankCopyWith(InternRank value, $Res Function(InternRank) _then) = _$InternRankCopyWithImpl;
@useResult
$Res call({
 int rank, int karma
});




}
/// @nodoc
class _$InternRankCopyWithImpl<$Res>
    implements $InternRankCopyWith<$Res> {
  _$InternRankCopyWithImpl(this._self, this._then);

  final InternRank _self;
  final $Res Function(InternRank) _then;

/// Create a copy of InternRank
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? karma = null,}) {
  return _then(InternRank(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InternRank].
extension InternRankPatterns on InternRank {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternRank value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternRank() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternRank value)  $default,){
final _that = this;
switch (_that) {
case _InternRank():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternRank value)?  $default,){
final _that = this;
switch (_that) {
case _InternRank() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  int karma)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternRank() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  int karma)  $default,) {final _that = this;
switch (_that) {
case _InternRank():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  int karma)?  $default,) {final _that = this;
switch (_that) {
case _InternRank() when $default != null:
return $default(_that.rank,_that.karma);case _:
  return null;

}
}

}

/// @nodoc


class _InternRank implements InternRank {
  const _InternRank({required this.rank, required this.karma});
  

/// Their place, from 1.
@override final  int rank;
/// What they earned as an intern, in earlier teams too.
@override final  int karma;

/// Create a copy of InternRank
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternRankCopyWith<_InternRank> get copyWith => __$InternRankCopyWithImpl<_InternRank>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternRank&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.karma, karma) || other.karma == karma));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rank,karma);
}

@override
String toString() {
    return 'InternRank(rank: $rank, karma: $karma)';
}


}

/// @nodoc
abstract mixin class _$InternRankCopyWith<$Res> implements $InternRankCopyWith<$Res> {
  factory _$InternRankCopyWith(_InternRank value, $Res Function(_InternRank) _then) = __$InternRankCopyWithImpl;
@override @useResult
$Res call({
 int rank, int karma
});




}
/// @nodoc
class __$InternRankCopyWithImpl<$Res>
    implements _$InternRankCopyWith<$Res> {
  __$InternRankCopyWithImpl(this._self, this._then);

  final _InternRank _self;
  final $Res Function(_InternRank) _then;

/// Create a copy of InternRank
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? karma = null,}) {
  return _then(_InternRank(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
