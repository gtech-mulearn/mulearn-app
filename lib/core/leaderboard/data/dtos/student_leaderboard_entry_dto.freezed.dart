// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_leaderboard_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentLeaderboardEntryDto {

 String get fullName; num get totalKarma; String? get institution; String? get muid; String? get profilePic; int? get rank;
/// Create a copy of StudentLeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentLeaderboardEntryDtoCopyWith<StudentLeaderboardEntryDto> get copyWith => _$StudentLeaderboardEntryDtoCopyWithImpl<StudentLeaderboardEntryDto>(this as StudentLeaderboardEntryDto, _$identity);

  /// Serializes this StudentLeaderboardEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentLeaderboardEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentLeaderboardEntryDto&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.totalKarma, _this.totalKarma) || other.totalKarma == _this.totalKarma)&&(identical(other.institution, _this.institution) || other.institution == _this.institution)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.profilePic, _this.profilePic) || other.profilePic == _this.profilePic)&&(identical(other.rank, _this.rank) || other.rank == _this.rank));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentLeaderboardEntryDto;
  return Object.hash(runtimeType,_this.fullName,_this.totalKarma,_this.institution,_this.muid,_this.profilePic,_this.rank);
}

@override
String toString() {
  final _this = this as StudentLeaderboardEntryDto;
  return 'StudentLeaderboardEntryDto(fullName: ${_this.fullName}, totalKarma: ${_this.totalKarma}, institution: ${_this.institution}, muid: ${_this.muid}, profilePic: ${_this.profilePic}, rank: ${_this.rank})';
}


}

/// @nodoc
abstract mixin class $StudentLeaderboardEntryDtoCopyWith<$Res>  {
  factory $StudentLeaderboardEntryDtoCopyWith(StudentLeaderboardEntryDto value, $Res Function(StudentLeaderboardEntryDto) _then) = _$StudentLeaderboardEntryDtoCopyWithImpl;
@useResult
$Res call({
 String fullName, num totalKarma, String? institution, String? muid, String? profilePic, int? rank
});




}
/// @nodoc
class _$StudentLeaderboardEntryDtoCopyWithImpl<$Res>
    implements $StudentLeaderboardEntryDtoCopyWith<$Res> {
  _$StudentLeaderboardEntryDtoCopyWithImpl(this._self, this._then);

  final StudentLeaderboardEntryDto _self;
  final $Res Function(StudentLeaderboardEntryDto) _then;

/// Create a copy of StudentLeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? totalKarma = null,Object? institution = freezed,Object? muid = freezed,Object? profilePic = freezed,Object? rank = freezed,}) {
  return _then(StudentLeaderboardEntryDto(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,totalKarma: null == totalKarma ? _self.totalKarma : totalKarma // ignore: cast_nullable_to_non_nullable
as num,institution: freezed == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String?,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentLeaderboardEntryDto].
extension StudentLeaderboardEntryDtoPatterns on StudentLeaderboardEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentLeaderboardEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentLeaderboardEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentLeaderboardEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _StudentLeaderboardEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentLeaderboardEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _StudentLeaderboardEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullName,  num totalKarma,  String? institution,  String? muid,  String? profilePic,  int? rank)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentLeaderboardEntryDto() when $default != null:
return $default(_that.fullName,_that.totalKarma,_that.institution,_that.muid,_that.profilePic,_that.rank);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullName,  num totalKarma,  String? institution,  String? muid,  String? profilePic,  int? rank)  $default,) {final _that = this;
switch (_that) {
case _StudentLeaderboardEntryDto():
return $default(_that.fullName,_that.totalKarma,_that.institution,_that.muid,_that.profilePic,_that.rank);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullName,  num totalKarma,  String? institution,  String? muid,  String? profilePic,  int? rank)?  $default,) {final _that = this;
switch (_that) {
case _StudentLeaderboardEntryDto() when $default != null:
return $default(_that.fullName,_that.totalKarma,_that.institution,_that.muid,_that.profilePic,_that.rank);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentLeaderboardEntryDto extends StudentLeaderboardEntryDto {
  const _StudentLeaderboardEntryDto({required this.fullName, required this.totalKarma, this.institution, this.muid, this.profilePic, this.rank}): super._();
  factory _StudentLeaderboardEntryDto.fromJson(Map<String, dynamic> json) => _$StudentLeaderboardEntryDtoFromJson(json);

@override final  String fullName;
@override final  num totalKarma;
@override final  String? institution;
@override final  String? muid;
@override final  String? profilePic;
@override final  int? rank;

/// Create a copy of StudentLeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentLeaderboardEntryDtoCopyWith<_StudentLeaderboardEntryDto> get copyWith => __$StudentLeaderboardEntryDtoCopyWithImpl<_StudentLeaderboardEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentLeaderboardEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentLeaderboardEntryDto&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.totalKarma, totalKarma) || other.totalKarma == totalKarma)&&(identical(other.institution, institution) || other.institution == institution)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.profilePic, profilePic) || other.profilePic == profilePic)&&(identical(other.rank, rank) || other.rank == rank));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fullName,totalKarma,institution,muid,profilePic,rank);
}

@override
String toString() {
    return 'StudentLeaderboardEntryDto(fullName: $fullName, totalKarma: $totalKarma, institution: $institution, muid: $muid, profilePic: $profilePic, rank: $rank)';
}


}

/// @nodoc
abstract mixin class _$StudentLeaderboardEntryDtoCopyWith<$Res> implements $StudentLeaderboardEntryDtoCopyWith<$Res> {
  factory _$StudentLeaderboardEntryDtoCopyWith(_StudentLeaderboardEntryDto value, $Res Function(_StudentLeaderboardEntryDto) _then) = __$StudentLeaderboardEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String fullName, num totalKarma, String? institution, String? muid, String? profilePic, int? rank
});




}
/// @nodoc
class __$StudentLeaderboardEntryDtoCopyWithImpl<$Res>
    implements _$StudentLeaderboardEntryDtoCopyWith<$Res> {
  __$StudentLeaderboardEntryDtoCopyWithImpl(this._self, this._then);

  final _StudentLeaderboardEntryDto _self;
  final $Res Function(_StudentLeaderboardEntryDto) _then;

/// Create a copy of StudentLeaderboardEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? totalKarma = null,Object? institution = freezed,Object? muid = freezed,Object? profilePic = freezed,Object? rank = freezed,}) {
  return _then(_StudentLeaderboardEntryDto(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,totalKarma: null == totalKarma ? _self.totalKarma : totalKarma // ignore: cast_nullable_to_non_nullable
as num,institution: freezed == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as String?,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
