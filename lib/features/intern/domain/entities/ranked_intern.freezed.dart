// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranked_intern.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankedIntern {

/// Their place, from 1. No two people share one.
 int get rank; String get muid; String get name;/// What they earned as an intern, in earlier teams too.
 int get karma; String? get photoUrl;/// The team they work in.
 InternTeam? get team;
/// Create a copy of RankedIntern
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankedInternCopyWith<RankedIntern> get copyWith => _$RankedInternCopyWithImpl<RankedIntern>(this as RankedIntern, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RankedIntern;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankedIntern&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.team, _this.team) || other.team == _this.team));
}


@override
int get hashCode {
  final _this = this as RankedIntern;
  return Object.hash(runtimeType,_this.rank,_this.muid,_this.name,_this.karma,_this.photoUrl,_this.team);
}

@override
String toString() {
  final _this = this as RankedIntern;
  return 'RankedIntern(rank: ${_this.rank}, muid: ${_this.muid}, name: ${_this.name}, karma: ${_this.karma}, photoUrl: ${_this.photoUrl}, team: ${_this.team})';
}


}

/// @nodoc
abstract mixin class $RankedInternCopyWith<$Res>  {
  factory $RankedInternCopyWith(RankedIntern value, $Res Function(RankedIntern) _then) = _$RankedInternCopyWithImpl;
@useResult
$Res call({
 int rank, String muid, String name, int karma, String? photoUrl, InternTeam? team
});


$InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class _$RankedInternCopyWithImpl<$Res>
    implements $RankedInternCopyWith<$Res> {
  _$RankedInternCopyWithImpl(this._self, this._then);

  final RankedIntern _self;
  final $Res Function(RankedIntern) _then;

/// Create a copy of RankedIntern
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? muid = null,Object? name = null,Object? karma = null,Object? photoUrl = freezed,Object? team = freezed,}) {
  return _then(RankedIntern(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,
  ));
}
/// Create a copy of RankedIntern
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}


/// Adds pattern-matching-related methods to [RankedIntern].
extension RankedInternPatterns on RankedIntern {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankedIntern value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankedIntern() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankedIntern value)  $default,){
final _that = this;
switch (_that) {
case _RankedIntern():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankedIntern value)?  $default,){
final _that = this;
switch (_that) {
case _RankedIntern() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  String muid,  String name,  int karma,  String? photoUrl,  InternTeam? team)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankedIntern() when $default != null:
return $default(_that.rank,_that.muid,_that.name,_that.karma,_that.photoUrl,_that.team);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  String muid,  String name,  int karma,  String? photoUrl,  InternTeam? team)  $default,) {final _that = this;
switch (_that) {
case _RankedIntern():
return $default(_that.rank,_that.muid,_that.name,_that.karma,_that.photoUrl,_that.team);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  String muid,  String name,  int karma,  String? photoUrl,  InternTeam? team)?  $default,) {final _that = this;
switch (_that) {
case _RankedIntern() when $default != null:
return $default(_that.rank,_that.muid,_that.name,_that.karma,_that.photoUrl,_that.team);case _:
  return null;

}
}

}

/// @nodoc


class _RankedIntern implements RankedIntern {
  const _RankedIntern({required this.rank, required this.muid, required this.name, required this.karma, this.photoUrl, this.team});
  

/// Their place, from 1. No two people share one.
@override final  int rank;
@override final  String muid;
@override final  String name;
/// What they earned as an intern, in earlier teams too.
@override final  int karma;
@override final  String? photoUrl;
/// The team they work in.
@override final  InternTeam? team;

/// Create a copy of RankedIntern
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankedInternCopyWith<_RankedIntern> get copyWith => __$RankedInternCopyWithImpl<_RankedIntern>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankedIntern&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.name, name) || other.name == name)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.team, team) || other.team == team));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rank,muid,name,karma,photoUrl,team);
}

@override
String toString() {
    return 'RankedIntern(rank: $rank, muid: $muid, name: $name, karma: $karma, photoUrl: $photoUrl, team: $team)';
}


}

/// @nodoc
abstract mixin class _$RankedInternCopyWith<$Res> implements $RankedInternCopyWith<$Res> {
  factory _$RankedInternCopyWith(_RankedIntern value, $Res Function(_RankedIntern) _then) = __$RankedInternCopyWithImpl;
@override @useResult
$Res call({
 int rank, String muid, String name, int karma, String? photoUrl, InternTeam? team
});


@override $InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class __$RankedInternCopyWithImpl<$Res>
    implements _$RankedInternCopyWith<$Res> {
  __$RankedInternCopyWithImpl(this._self, this._then);

  final _RankedIntern _self;
  final $Res Function(_RankedIntern) _then;

/// Create a copy of RankedIntern
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? muid = null,Object? name = null,Object? karma = null,Object? photoUrl = freezed,Object? team = freezed,}) {
  return _then(_RankedIntern(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,
  ));
}

/// Create a copy of RankedIntern
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}

// dart format on
