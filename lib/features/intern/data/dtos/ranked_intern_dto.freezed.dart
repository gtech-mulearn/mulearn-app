// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranked_intern_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RankedInternDto {

 int get rank; String get muid;@JsonKey(fromJson: textOrNull) String? get fullName;@JsonKey(fromJson: textOrNull) String? get profilePic; InternTeamDto? get team;@JsonKey(fromJson: intOrNull) int? get karma;
/// Create a copy of RankedInternDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankedInternDtoCopyWith<RankedInternDto> get copyWith => _$RankedInternDtoCopyWithImpl<RankedInternDto>(this as RankedInternDto, _$identity);

  /// Serializes this RankedInternDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RankedInternDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankedInternDto&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.profilePic, _this.profilePic) || other.profilePic == _this.profilePic)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.karma, _this.karma) || other.karma == _this.karma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RankedInternDto;
  return Object.hash(runtimeType,_this.rank,_this.muid,_this.fullName,_this.profilePic,_this.team,_this.karma);
}

@override
String toString() {
  final _this = this as RankedInternDto;
  return 'RankedInternDto(rank: ${_this.rank}, muid: ${_this.muid}, fullName: ${_this.fullName}, profilePic: ${_this.profilePic}, team: ${_this.team}, karma: ${_this.karma})';
}


}

/// @nodoc
abstract mixin class $RankedInternDtoCopyWith<$Res>  {
  factory $RankedInternDtoCopyWith(RankedInternDto value, $Res Function(RankedInternDto) _then) = _$RankedInternDtoCopyWithImpl;
@useResult
$Res call({
 int rank, String muid,@JsonKey(fromJson: textOrNull) String? fullName,@JsonKey(fromJson: textOrNull) String? profilePic, InternTeamDto? team,@JsonKey(fromJson: intOrNull) int? karma
});


$InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class _$RankedInternDtoCopyWithImpl<$Res>
    implements $RankedInternDtoCopyWith<$Res> {
  _$RankedInternDtoCopyWithImpl(this._self, this._then);

  final RankedInternDto _self;
  final $Res Function(RankedInternDto) _then;

/// Create a copy of RankedInternDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? muid = null,Object? fullName = freezed,Object? profilePic = freezed,Object? team = freezed,Object? karma = freezed,}) {
  return _then(RankedInternDto(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of RankedInternDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamDtoCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamDtoCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}


/// Adds pattern-matching-related methods to [RankedInternDto].
extension RankedInternDtoPatterns on RankedInternDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankedInternDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankedInternDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankedInternDto value)  $default,){
final _that = this;
switch (_that) {
case _RankedInternDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankedInternDto value)?  $default,){
final _that = this;
switch (_that) {
case _RankedInternDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  String muid, @JsonKey(fromJson: textOrNull)  String? fullName, @JsonKey(fromJson: textOrNull)  String? profilePic,  InternTeamDto? team, @JsonKey(fromJson: intOrNull)  int? karma)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankedInternDto() when $default != null:
return $default(_that.rank,_that.muid,_that.fullName,_that.profilePic,_that.team,_that.karma);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  String muid, @JsonKey(fromJson: textOrNull)  String? fullName, @JsonKey(fromJson: textOrNull)  String? profilePic,  InternTeamDto? team, @JsonKey(fromJson: intOrNull)  int? karma)  $default,) {final _that = this;
switch (_that) {
case _RankedInternDto():
return $default(_that.rank,_that.muid,_that.fullName,_that.profilePic,_that.team,_that.karma);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  String muid, @JsonKey(fromJson: textOrNull)  String? fullName, @JsonKey(fromJson: textOrNull)  String? profilePic,  InternTeamDto? team, @JsonKey(fromJson: intOrNull)  int? karma)?  $default,) {final _that = this;
switch (_that) {
case _RankedInternDto() when $default != null:
return $default(_that.rank,_that.muid,_that.fullName,_that.profilePic,_that.team,_that.karma);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RankedInternDto extends RankedInternDto {
  const _RankedInternDto({required this.rank, required this.muid, @JsonKey(fromJson: textOrNull) this.fullName, @JsonKey(fromJson: textOrNull) this.profilePic, this.team, @JsonKey(fromJson: intOrNull) this.karma}): super._();
  factory _RankedInternDto.fromJson(Map<String, dynamic> json) => _$RankedInternDtoFromJson(json);

@override final  int rank;
@override final  String muid;
@override@JsonKey(fromJson: textOrNull) final  String? fullName;
@override@JsonKey(fromJson: textOrNull) final  String? profilePic;
@override final  InternTeamDto? team;
@override@JsonKey(fromJson: intOrNull) final  int? karma;

/// Create a copy of RankedInternDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankedInternDtoCopyWith<_RankedInternDto> get copyWith => __$RankedInternDtoCopyWithImpl<_RankedInternDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RankedInternDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankedInternDto&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.profilePic, profilePic) || other.profilePic == profilePic)&&(identical(other.team, team) || other.team == team)&&(identical(other.karma, karma) || other.karma == karma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rank,muid,fullName,profilePic,team,karma);
}

@override
String toString() {
    return 'RankedInternDto(rank: $rank, muid: $muid, fullName: $fullName, profilePic: $profilePic, team: $team, karma: $karma)';
}


}

/// @nodoc
abstract mixin class _$RankedInternDtoCopyWith<$Res> implements $RankedInternDtoCopyWith<$Res> {
  factory _$RankedInternDtoCopyWith(_RankedInternDto value, $Res Function(_RankedInternDto) _then) = __$RankedInternDtoCopyWithImpl;
@override @useResult
$Res call({
 int rank, String muid,@JsonKey(fromJson: textOrNull) String? fullName,@JsonKey(fromJson: textOrNull) String? profilePic, InternTeamDto? team,@JsonKey(fromJson: intOrNull) int? karma
});


@override $InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class __$RankedInternDtoCopyWithImpl<$Res>
    implements _$RankedInternDtoCopyWith<$Res> {
  __$RankedInternDtoCopyWithImpl(this._self, this._then);

  final _RankedInternDto _self;
  final $Res Function(_RankedInternDto) _then;

/// Create a copy of RankedInternDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? muid = null,Object? fullName = freezed,Object? profilePic = freezed,Object? team = freezed,Object? karma = freezed,}) {
  return _then(_RankedInternDto(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of RankedInternDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamDtoCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamDtoCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}

// dart format on
