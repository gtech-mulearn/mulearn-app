// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_member_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamMemberDto {

 String get muid;@JsonKey(fromJson: textOrNull) String? get fullName;@JsonKey(fromJson: textOrNull) String? get profilePic;@JsonKey(fromJson: isTrue) bool get isLead;
/// Create a copy of TeamMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamMemberDtoCopyWith<TeamMemberDto> get copyWith => _$TeamMemberDtoCopyWithImpl<TeamMemberDto>(this as TeamMemberDto, _$identity);

  /// Serializes this TeamMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeamMemberDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamMemberDto&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.profilePic, _this.profilePic) || other.profilePic == _this.profilePic)&&(identical(other.isLead, _this.isLead) || other.isLead == _this.isLead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeamMemberDto;
  return Object.hash(runtimeType,_this.muid,_this.fullName,_this.profilePic,_this.isLead);
}

@override
String toString() {
  final _this = this as TeamMemberDto;
  return 'TeamMemberDto(muid: ${_this.muid}, fullName: ${_this.fullName}, profilePic: ${_this.profilePic}, isLead: ${_this.isLead})';
}


}

/// @nodoc
abstract mixin class $TeamMemberDtoCopyWith<$Res>  {
  factory $TeamMemberDtoCopyWith(TeamMemberDto value, $Res Function(TeamMemberDto) _then) = _$TeamMemberDtoCopyWithImpl;
@useResult
$Res call({
 String muid,@JsonKey(fromJson: textOrNull) String? fullName,@JsonKey(fromJson: textOrNull) String? profilePic,@JsonKey(fromJson: isTrue) bool isLead
});




}
/// @nodoc
class _$TeamMemberDtoCopyWithImpl<$Res>
    implements $TeamMemberDtoCopyWith<$Res> {
  _$TeamMemberDtoCopyWithImpl(this._self, this._then);

  final TeamMemberDto _self;
  final $Res Function(TeamMemberDto) _then;

/// Create a copy of TeamMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? muid = null,Object? fullName = freezed,Object? profilePic = freezed,Object? isLead = null,}) {
  return _then(TeamMemberDto(
muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,isLead: null == isLead ? _self.isLead : isLead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamMemberDto].
extension TeamMemberDtoPatterns on TeamMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String muid, @JsonKey(fromJson: textOrNull)  String? fullName, @JsonKey(fromJson: textOrNull)  String? profilePic, @JsonKey(fromJson: isTrue)  bool isLead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamMemberDto() when $default != null:
return $default(_that.muid,_that.fullName,_that.profilePic,_that.isLead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String muid, @JsonKey(fromJson: textOrNull)  String? fullName, @JsonKey(fromJson: textOrNull)  String? profilePic, @JsonKey(fromJson: isTrue)  bool isLead)  $default,) {final _that = this;
switch (_that) {
case _TeamMemberDto():
return $default(_that.muid,_that.fullName,_that.profilePic,_that.isLead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String muid, @JsonKey(fromJson: textOrNull)  String? fullName, @JsonKey(fromJson: textOrNull)  String? profilePic, @JsonKey(fromJson: isTrue)  bool isLead)?  $default,) {final _that = this;
switch (_that) {
case _TeamMemberDto() when $default != null:
return $default(_that.muid,_that.fullName,_that.profilePic,_that.isLead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamMemberDto extends TeamMemberDto {
  const _TeamMemberDto({required this.muid, @JsonKey(fromJson: textOrNull) this.fullName, @JsonKey(fromJson: textOrNull) this.profilePic, @JsonKey(fromJson: isTrue) this.isLead = false}): super._();
  factory _TeamMemberDto.fromJson(Map<String, dynamic> json) => _$TeamMemberDtoFromJson(json);

@override final  String muid;
@override@JsonKey(fromJson: textOrNull) final  String? fullName;
@override@JsonKey(fromJson: textOrNull) final  String? profilePic;
@override@JsonKey(fromJson: isTrue) final  bool isLead;

/// Create a copy of TeamMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamMemberDtoCopyWith<_TeamMemberDto> get copyWith => __$TeamMemberDtoCopyWithImpl<_TeamMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamMemberDto&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.profilePic, profilePic) || other.profilePic == profilePic)&&(identical(other.isLead, isLead) || other.isLead == isLead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,muid,fullName,profilePic,isLead);
}

@override
String toString() {
    return 'TeamMemberDto(muid: $muid, fullName: $fullName, profilePic: $profilePic, isLead: $isLead)';
}


}

/// @nodoc
abstract mixin class _$TeamMemberDtoCopyWith<$Res> implements $TeamMemberDtoCopyWith<$Res> {
  factory _$TeamMemberDtoCopyWith(_TeamMemberDto value, $Res Function(_TeamMemberDto) _then) = __$TeamMemberDtoCopyWithImpl;
@override @useResult
$Res call({
 String muid,@JsonKey(fromJson: textOrNull) String? fullName,@JsonKey(fromJson: textOrNull) String? profilePic,@JsonKey(fromJson: isTrue) bool isLead
});




}
/// @nodoc
class __$TeamMemberDtoCopyWithImpl<$Res>
    implements _$TeamMemberDtoCopyWith<$Res> {
  __$TeamMemberDtoCopyWithImpl(this._self, this._then);

  final _TeamMemberDto _self;
  final $Res Function(_TeamMemberDto) _then;

/// Create a copy of TeamMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? muid = null,Object? fullName = freezed,Object? profilePic = freezed,Object? isLead = null,}) {
  return _then(_TeamMemberDto(
muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,isLead: null == isLead ? _self.isLead : isLead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
