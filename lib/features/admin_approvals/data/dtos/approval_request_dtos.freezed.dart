// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approval_request_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RoleRequestDto {

@JsonKey(fromJson: _id) String get id; String get roleTitle; String? get fullName; String? get muid; String? get email; String? get mobile; String? get createdAt; Map<String, dynamic>? get district; List<Map<String, dynamic>> get organizations;
/// Create a copy of RoleRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleRequestDtoCopyWith<RoleRequestDto> get copyWith => _$RoleRequestDtoCopyWithImpl<RoleRequestDto>(this as RoleRequestDto, _$identity);

  /// Serializes this RoleRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoleRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.roleTitle, _this.roleTitle) || other.roleTitle == _this.roleTitle)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.mobile, _this.mobile) || other.mobile == _this.mobile)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.district, _this.district)&&const DeepCollectionEquality().equals(other.organizations, _this.organizations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoleRequestDto;
  return Object.hash(runtimeType,_this.id,_this.roleTitle,_this.fullName,_this.muid,_this.email,_this.mobile,_this.createdAt,const DeepCollectionEquality().hash(_this.district),const DeepCollectionEquality().hash(_this.organizations));
}

@override
String toString() {
  final _this = this as RoleRequestDto;
  return 'RoleRequestDto(id: ${_this.id}, roleTitle: ${_this.roleTitle}, fullName: ${_this.fullName}, muid: ${_this.muid}, email: ${_this.email}, mobile: ${_this.mobile}, createdAt: ${_this.createdAt}, district: ${_this.district}, organizations: ${_this.organizations})';
}


}

/// @nodoc
abstract mixin class $RoleRequestDtoCopyWith<$Res>  {
  factory $RoleRequestDtoCopyWith(RoleRequestDto value, $Res Function(RoleRequestDto) _then) = _$RoleRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) String id, String roleTitle, String? fullName, String? muid, String? email, String? mobile, String? createdAt, Map<String, dynamic>? district, List<Map<String, dynamic>> organizations
});




}
/// @nodoc
class _$RoleRequestDtoCopyWithImpl<$Res>
    implements $RoleRequestDtoCopyWith<$Res> {
  _$RoleRequestDtoCopyWithImpl(this._self, this._then);

  final RoleRequestDto _self;
  final $Res Function(RoleRequestDto) _then;

/// Create a copy of RoleRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roleTitle = null,Object? fullName = freezed,Object? muid = freezed,Object? email = freezed,Object? mobile = freezed,Object? createdAt = freezed,Object? district = freezed,Object? organizations = null,}) {
  return _then(RoleRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roleTitle: null == roleTitle ? _self.roleTitle : roleTitle // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,organizations: null == organizations ? _self.organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}

}


/// Adds pattern-matching-related methods to [RoleRequestDto].
extension RoleRequestDtoPatterns on RoleRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoleRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoleRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoleRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _RoleRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoleRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _RoleRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String roleTitle,  String? fullName,  String? muid,  String? email,  String? mobile,  String? createdAt,  Map<String, dynamic>? district,  List<Map<String, dynamic>> organizations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoleRequestDto() when $default != null:
return $default(_that.id,_that.roleTitle,_that.fullName,_that.muid,_that.email,_that.mobile,_that.createdAt,_that.district,_that.organizations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String roleTitle,  String? fullName,  String? muid,  String? email,  String? mobile,  String? createdAt,  Map<String, dynamic>? district,  List<Map<String, dynamic>> organizations)  $default,) {final _that = this;
switch (_that) {
case _RoleRequestDto():
return $default(_that.id,_that.roleTitle,_that.fullName,_that.muid,_that.email,_that.mobile,_that.createdAt,_that.district,_that.organizations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  String id,  String roleTitle,  String? fullName,  String? muid,  String? email,  String? mobile,  String? createdAt,  Map<String, dynamic>? district,  List<Map<String, dynamic>> organizations)?  $default,) {final _that = this;
switch (_that) {
case _RoleRequestDto() when $default != null:
return $default(_that.id,_that.roleTitle,_that.fullName,_that.muid,_that.email,_that.mobile,_that.createdAt,_that.district,_that.organizations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoleRequestDto extends RoleRequestDto {
  const _RoleRequestDto({@JsonKey(fromJson: _id) required this.id, this.roleTitle = '', this.fullName, this.muid, this.email, this.mobile, this.createdAt,  Map<String, dynamic>? district,  List<Map<String, dynamic>> organizations = const <Map<String, dynamic>>[]}): _district = district,_organizations = organizations,super._();
  factory _RoleRequestDto.fromJson(Map<String, dynamic> json) => _$RoleRequestDtoFromJson(json);

@override@JsonKey(fromJson: _id) final  String id;
@override@JsonKey() final  String roleTitle;
@override final  String? fullName;
@override final  String? muid;
@override final  String? email;
@override final  String? mobile;
@override final  String? createdAt;
 final  Map<String, dynamic>? _district;
@override Map<String, dynamic>? get district {
  final value = _district;
  if (value == null) return null;
  if (_district is EqualUnmodifiableMapView) return _district;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<Map<String, dynamic>> _organizations;
@override@JsonKey() List<Map<String, dynamic>> get organizations {
  if (_organizations is EqualUnmodifiableListView) return _organizations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_organizations);
}


/// Create a copy of RoleRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleRequestDtoCopyWith<_RoleRequestDto> get copyWith => __$RoleRequestDtoCopyWithImpl<_RoleRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoleRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.roleTitle, roleTitle) || other.roleTitle == roleTitle)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.district, _district)&&const DeepCollectionEquality().equals(other.organizations, _organizations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,roleTitle,fullName,muid,email,mobile,createdAt,const DeepCollectionEquality().hash(_district),const DeepCollectionEquality().hash(_organizations));
}

@override
String toString() {
    return 'RoleRequestDto(id: $id, roleTitle: $roleTitle, fullName: $fullName, muid: $muid, email: $email, mobile: $mobile, createdAt: $createdAt, district: $district, organizations: $organizations)';
}


}

/// @nodoc
abstract mixin class _$RoleRequestDtoCopyWith<$Res> implements $RoleRequestDtoCopyWith<$Res> {
  factory _$RoleRequestDtoCopyWith(_RoleRequestDto value, $Res Function(_RoleRequestDto) _then) = __$RoleRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) String id, String roleTitle, String? fullName, String? muid, String? email, String? mobile, String? createdAt, Map<String, dynamic>? district, List<Map<String, dynamic>> organizations
});




}
/// @nodoc
class __$RoleRequestDtoCopyWithImpl<$Res>
    implements _$RoleRequestDtoCopyWith<$Res> {
  __$RoleRequestDtoCopyWithImpl(this._self, this._then);

  final _RoleRequestDto _self;
  final $Res Function(_RoleRequestDto) _then;

/// Create a copy of RoleRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roleTitle = null,Object? fullName = freezed,Object? muid = freezed,Object? email = freezed,Object? mobile = freezed,Object? createdAt = freezed,Object? district = freezed,Object? organizations = null,}) {
  return _then(_RoleRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roleTitle: null == roleTitle ? _self.roleTitle : roleTitle // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self._district : district // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,organizations: null == organizations ? _self._organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}


}


/// @nodoc
mixin _$MentorRequestDto {

@JsonKey(fromJson: _id) String get id; String? get userFullName; String? get userEmail; String? get muid; String? get reason; String? get mentorTier; String? get orgName; String? get createdAt;
/// Create a copy of MentorRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorRequestDtoCopyWith<MentorRequestDto> get copyWith => _$MentorRequestDtoCopyWithImpl<MentorRequestDto>(this as MentorRequestDto, _$identity);

  /// Serializes this MentorRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MentorRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userFullName, _this.userFullName) || other.userFullName == _this.userFullName)&&(identical(other.userEmail, _this.userEmail) || other.userEmail == _this.userEmail)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.mentorTier, _this.mentorTier) || other.mentorTier == _this.mentorTier)&&(identical(other.orgName, _this.orgName) || other.orgName == _this.orgName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MentorRequestDto;
  return Object.hash(runtimeType,_this.id,_this.userFullName,_this.userEmail,_this.muid,_this.reason,_this.mentorTier,_this.orgName,_this.createdAt);
}

@override
String toString() {
  final _this = this as MentorRequestDto;
  return 'MentorRequestDto(id: ${_this.id}, userFullName: ${_this.userFullName}, userEmail: ${_this.userEmail}, muid: ${_this.muid}, reason: ${_this.reason}, mentorTier: ${_this.mentorTier}, orgName: ${_this.orgName}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MentorRequestDtoCopyWith<$Res>  {
  factory $MentorRequestDtoCopyWith(MentorRequestDto value, $Res Function(MentorRequestDto) _then) = _$MentorRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) String id, String? userFullName, String? userEmail, String? muid, String? reason, String? mentorTier, String? orgName, String? createdAt
});




}
/// @nodoc
class _$MentorRequestDtoCopyWithImpl<$Res>
    implements $MentorRequestDtoCopyWith<$Res> {
  _$MentorRequestDtoCopyWithImpl(this._self, this._then);

  final MentorRequestDto _self;
  final $Res Function(MentorRequestDto) _then;

/// Create a copy of MentorRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userFullName = freezed,Object? userEmail = freezed,Object? muid = freezed,Object? reason = freezed,Object? mentorTier = freezed,Object? orgName = freezed,Object? createdAt = freezed,}) {
  return _then(MentorRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userFullName: freezed == userFullName ? _self.userFullName : userFullName // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,mentorTier: freezed == mentorTier ? _self.mentorTier : mentorTier // ignore: cast_nullable_to_non_nullable
as String?,orgName: freezed == orgName ? _self.orgName : orgName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorRequestDto].
extension MentorRequestDtoPatterns on MentorRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _MentorRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _MentorRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String? userFullName,  String? userEmail,  String? muid,  String? reason,  String? mentorTier,  String? orgName,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorRequestDto() when $default != null:
return $default(_that.id,_that.userFullName,_that.userEmail,_that.muid,_that.reason,_that.mentorTier,_that.orgName,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String? userFullName,  String? userEmail,  String? muid,  String? reason,  String? mentorTier,  String? orgName,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _MentorRequestDto():
return $default(_that.id,_that.userFullName,_that.userEmail,_that.muid,_that.reason,_that.mentorTier,_that.orgName,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  String id,  String? userFullName,  String? userEmail,  String? muid,  String? reason,  String? mentorTier,  String? orgName,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MentorRequestDto() when $default != null:
return $default(_that.id,_that.userFullName,_that.userEmail,_that.muid,_that.reason,_that.mentorTier,_that.orgName,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MentorRequestDto extends MentorRequestDto {
  const _MentorRequestDto({@JsonKey(fromJson: _id) required this.id, this.userFullName, this.userEmail, this.muid, this.reason, this.mentorTier, this.orgName, this.createdAt}): super._();
  factory _MentorRequestDto.fromJson(Map<String, dynamic> json) => _$MentorRequestDtoFromJson(json);

@override@JsonKey(fromJson: _id) final  String id;
@override final  String? userFullName;
@override final  String? userEmail;
@override final  String? muid;
@override final  String? reason;
@override final  String? mentorTier;
@override final  String? orgName;
@override final  String? createdAt;

/// Create a copy of MentorRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorRequestDtoCopyWith<_MentorRequestDto> get copyWith => __$MentorRequestDtoCopyWithImpl<_MentorRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MentorRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userFullName, userFullName) || other.userFullName == userFullName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.mentorTier, mentorTier) || other.mentorTier == mentorTier)&&(identical(other.orgName, orgName) || other.orgName == orgName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userFullName,userEmail,muid,reason,mentorTier,orgName,createdAt);
}

@override
String toString() {
    return 'MentorRequestDto(id: $id, userFullName: $userFullName, userEmail: $userEmail, muid: $muid, reason: $reason, mentorTier: $mentorTier, orgName: $orgName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MentorRequestDtoCopyWith<$Res> implements $MentorRequestDtoCopyWith<$Res> {
  factory _$MentorRequestDtoCopyWith(_MentorRequestDto value, $Res Function(_MentorRequestDto) _then) = __$MentorRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) String id, String? userFullName, String? userEmail, String? muid, String? reason, String? mentorTier, String? orgName, String? createdAt
});




}
/// @nodoc
class __$MentorRequestDtoCopyWithImpl<$Res>
    implements _$MentorRequestDtoCopyWith<$Res> {
  __$MentorRequestDtoCopyWithImpl(this._self, this._then);

  final _MentorRequestDto _self;
  final $Res Function(_MentorRequestDto) _then;

/// Create a copy of MentorRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userFullName = freezed,Object? userEmail = freezed,Object? muid = freezed,Object? reason = freezed,Object? mentorTier = freezed,Object? orgName = freezed,Object? createdAt = freezed,}) {
  return _then(_MentorRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userFullName: freezed == userFullName ? _self.userFullName : userFullName // ignore: cast_nullable_to_non_nullable
as String?,userEmail: freezed == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String?,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,mentorTier: freezed == mentorTier ? _self.mentorTier : mentorTier // ignore: cast_nullable_to_non_nullable
as String?,orgName: freezed == orgName ? _self.orgName : orgName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TaskRequestDto {

@JsonKey(fromJson: _id) String get id; String get title;@JsonKey(fromJson: _int) int get karma; String? get hashtag; String? get description; Map<String, dynamic>? get ig; Map<String, dynamic>? get type; Map<String, dynamic>? get requestedBy; String? get companyName; String? get requestedAt; String? get createdAt;
/// Create a copy of TaskRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskRequestDtoCopyWith<TaskRequestDto> get copyWith => _$TaskRequestDtoCopyWithImpl<TaskRequestDto>(this as TaskRequestDto, _$identity);

  /// Serializes this TaskRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaskRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.ig, _this.ig)&&const DeepCollectionEquality().equals(other.type, _this.type)&&const DeepCollectionEquality().equals(other.requestedBy, _this.requestedBy)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.requestedAt, _this.requestedAt) || other.requestedAt == _this.requestedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskRequestDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.karma,_this.hashtag,_this.description,const DeepCollectionEquality().hash(_this.ig),const DeepCollectionEquality().hash(_this.type),const DeepCollectionEquality().hash(_this.requestedBy),_this.companyName,_this.requestedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as TaskRequestDto;
  return 'TaskRequestDto(id: ${_this.id}, title: ${_this.title}, karma: ${_this.karma}, hashtag: ${_this.hashtag}, description: ${_this.description}, ig: ${_this.ig}, type: ${_this.type}, requestedBy: ${_this.requestedBy}, companyName: ${_this.companyName}, requestedAt: ${_this.requestedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $TaskRequestDtoCopyWith<$Res>  {
  factory $TaskRequestDtoCopyWith(TaskRequestDto value, $Res Function(TaskRequestDto) _then) = _$TaskRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) String id, String title,@JsonKey(fromJson: _int) int karma, String? hashtag, String? description, Map<String, dynamic>? ig, Map<String, dynamic>? type, Map<String, dynamic>? requestedBy, String? companyName, String? requestedAt, String? createdAt
});




}
/// @nodoc
class _$TaskRequestDtoCopyWithImpl<$Res>
    implements $TaskRequestDtoCopyWith<$Res> {
  _$TaskRequestDtoCopyWithImpl(this._self, this._then);

  final TaskRequestDto _self;
  final $Res Function(TaskRequestDto) _then;

/// Create a copy of TaskRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? karma = null,Object? hashtag = freezed,Object? description = freezed,Object? ig = freezed,Object? type = freezed,Object? requestedBy = freezed,Object? companyName = freezed,Object? requestedAt = freezed,Object? createdAt = freezed,}) {
  return _then(TaskRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,requestedBy: freezed == requestedBy ? _self.requestedBy : requestedBy // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskRequestDto].
extension TaskRequestDtoPatterns on TaskRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _TaskRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaskRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String title, @JsonKey(fromJson: _int)  int karma,  String? hashtag,  String? description,  Map<String, dynamic>? ig,  Map<String, dynamic>? type,  Map<String, dynamic>? requestedBy,  String? companyName,  String? requestedAt,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskRequestDto() when $default != null:
return $default(_that.id,_that.title,_that.karma,_that.hashtag,_that.description,_that.ig,_that.type,_that.requestedBy,_that.companyName,_that.requestedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String title, @JsonKey(fromJson: _int)  int karma,  String? hashtag,  String? description,  Map<String, dynamic>? ig,  Map<String, dynamic>? type,  Map<String, dynamic>? requestedBy,  String? companyName,  String? requestedAt,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _TaskRequestDto():
return $default(_that.id,_that.title,_that.karma,_that.hashtag,_that.description,_that.ig,_that.type,_that.requestedBy,_that.companyName,_that.requestedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  String id,  String title, @JsonKey(fromJson: _int)  int karma,  String? hashtag,  String? description,  Map<String, dynamic>? ig,  Map<String, dynamic>? type,  Map<String, dynamic>? requestedBy,  String? companyName,  String? requestedAt,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TaskRequestDto() when $default != null:
return $default(_that.id,_that.title,_that.karma,_that.hashtag,_that.description,_that.ig,_that.type,_that.requestedBy,_that.companyName,_that.requestedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskRequestDto extends TaskRequestDto {
  const _TaskRequestDto({@JsonKey(fromJson: _id) required this.id, this.title = '', @JsonKey(fromJson: _int) this.karma = 0, this.hashtag, this.description,  Map<String, dynamic>? ig,  Map<String, dynamic>? type,  Map<String, dynamic>? requestedBy, this.companyName, this.requestedAt, this.createdAt}): _ig = ig,_type = type,_requestedBy = requestedBy,super._();
  factory _TaskRequestDto.fromJson(Map<String, dynamic> json) => _$TaskRequestDtoFromJson(json);

@override@JsonKey(fromJson: _id) final  String id;
@override@JsonKey() final  String title;
@override@JsonKey(fromJson: _int) final  int karma;
@override final  String? hashtag;
@override final  String? description;
 final  Map<String, dynamic>? _ig;
@override Map<String, dynamic>? get ig {
  final value = _ig;
  if (value == null) return null;
  if (_ig is EqualUnmodifiableMapView) return _ig;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _type;
@override Map<String, dynamic>? get type {
  final value = _type;
  if (value == null) return null;
  if (_type is EqualUnmodifiableMapView) return _type;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _requestedBy;
@override Map<String, dynamic>? get requestedBy {
  final value = _requestedBy;
  if (value == null) return null;
  if (_requestedBy is EqualUnmodifiableMapView) return _requestedBy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? companyName;
@override final  String? requestedAt;
@override final  String? createdAt;

/// Create a copy of TaskRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskRequestDtoCopyWith<_TaskRequestDto> get copyWith => __$TaskRequestDtoCopyWithImpl<_TaskRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.ig, _ig)&&const DeepCollectionEquality().equals(other.type, _type)&&const DeepCollectionEquality().equals(other.requestedBy, _requestedBy)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,karma,hashtag,description,const DeepCollectionEquality().hash(_ig),const DeepCollectionEquality().hash(_type),const DeepCollectionEquality().hash(_requestedBy),companyName,requestedAt,createdAt);
}

@override
String toString() {
    return 'TaskRequestDto(id: $id, title: $title, karma: $karma, hashtag: $hashtag, description: $description, ig: $ig, type: $type, requestedBy: $requestedBy, companyName: $companyName, requestedAt: $requestedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TaskRequestDtoCopyWith<$Res> implements $TaskRequestDtoCopyWith<$Res> {
  factory _$TaskRequestDtoCopyWith(_TaskRequestDto value, $Res Function(_TaskRequestDto) _then) = __$TaskRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) String id, String title,@JsonKey(fromJson: _int) int karma, String? hashtag, String? description, Map<String, dynamic>? ig, Map<String, dynamic>? type, Map<String, dynamic>? requestedBy, String? companyName, String? requestedAt, String? createdAt
});




}
/// @nodoc
class __$TaskRequestDtoCopyWithImpl<$Res>
    implements _$TaskRequestDtoCopyWith<$Res> {
  __$TaskRequestDtoCopyWithImpl(this._self, this._then);

  final _TaskRequestDto _self;
  final $Res Function(_TaskRequestDto) _then;

/// Create a copy of TaskRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? karma = null,Object? hashtag = freezed,Object? description = freezed,Object? ig = freezed,Object? type = freezed,Object? requestedBy = freezed,Object? companyName = freezed,Object? requestedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_TaskRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,ig: freezed == ig ? _self._ig : ig // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,type: freezed == type ? _self._type : type // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,requestedBy: freezed == requestedBy ? _self._requestedBy : requestedBy // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrganisationRequestDto {

@JsonKey(fromJson: _id) String get id; String get title; String get orgType;@JsonKey(fromJson: _intOrNull) int? get graduationYear; String? get department; String? get createdBy; String? get createdByMuid; String? get createdByEmail; String? get createdAt;
/// Create a copy of OrganisationRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrganisationRequestDtoCopyWith<OrganisationRequestDto> get copyWith => _$OrganisationRequestDtoCopyWithImpl<OrganisationRequestDto>(this as OrganisationRequestDto, _$identity);

  /// Serializes this OrganisationRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrganisationRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrganisationRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.orgType, _this.orgType) || other.orgType == _this.orgType)&&(identical(other.graduationYear, _this.graduationYear) || other.graduationYear == _this.graduationYear)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.createdByMuid, _this.createdByMuid) || other.createdByMuid == _this.createdByMuid)&&(identical(other.createdByEmail, _this.createdByEmail) || other.createdByEmail == _this.createdByEmail)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrganisationRequestDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.orgType,_this.graduationYear,_this.department,_this.createdBy,_this.createdByMuid,_this.createdByEmail,_this.createdAt);
}

@override
String toString() {
  final _this = this as OrganisationRequestDto;
  return 'OrganisationRequestDto(id: ${_this.id}, title: ${_this.title}, orgType: ${_this.orgType}, graduationYear: ${_this.graduationYear}, department: ${_this.department}, createdBy: ${_this.createdBy}, createdByMuid: ${_this.createdByMuid}, createdByEmail: ${_this.createdByEmail}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $OrganisationRequestDtoCopyWith<$Res>  {
  factory $OrganisationRequestDtoCopyWith(OrganisationRequestDto value, $Res Function(OrganisationRequestDto) _then) = _$OrganisationRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) String id, String title, String orgType,@JsonKey(fromJson: _intOrNull) int? graduationYear, String? department, String? createdBy, String? createdByMuid, String? createdByEmail, String? createdAt
});




}
/// @nodoc
class _$OrganisationRequestDtoCopyWithImpl<$Res>
    implements $OrganisationRequestDtoCopyWith<$Res> {
  _$OrganisationRequestDtoCopyWithImpl(this._self, this._then);

  final OrganisationRequestDto _self;
  final $Res Function(OrganisationRequestDto) _then;

/// Create a copy of OrganisationRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? orgType = null,Object? graduationYear = freezed,Object? department = freezed,Object? createdBy = freezed,Object? createdByMuid = freezed,Object? createdByEmail = freezed,Object? createdAt = freezed,}) {
  return _then(OrganisationRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,orgType: null == orgType ? _self.orgType : orgType // ignore: cast_nullable_to_non_nullable
as String,graduationYear: freezed == graduationYear ? _self.graduationYear : graduationYear // ignore: cast_nullable_to_non_nullable
as int?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdByMuid: freezed == createdByMuid ? _self.createdByMuid : createdByMuid // ignore: cast_nullable_to_non_nullable
as String?,createdByEmail: freezed == createdByEmail ? _self.createdByEmail : createdByEmail // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrganisationRequestDto].
extension OrganisationRequestDtoPatterns on OrganisationRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrganisationRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrganisationRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrganisationRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _OrganisationRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrganisationRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrganisationRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String title,  String orgType, @JsonKey(fromJson: _intOrNull)  int? graduationYear,  String? department,  String? createdBy,  String? createdByMuid,  String? createdByEmail,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrganisationRequestDto() when $default != null:
return $default(_that.id,_that.title,_that.orgType,_that.graduationYear,_that.department,_that.createdBy,_that.createdByMuid,_that.createdByEmail,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String title,  String orgType, @JsonKey(fromJson: _intOrNull)  int? graduationYear,  String? department,  String? createdBy,  String? createdByMuid,  String? createdByEmail,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _OrganisationRequestDto():
return $default(_that.id,_that.title,_that.orgType,_that.graduationYear,_that.department,_that.createdBy,_that.createdByMuid,_that.createdByEmail,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  String id,  String title,  String orgType, @JsonKey(fromJson: _intOrNull)  int? graduationYear,  String? department,  String? createdBy,  String? createdByMuid,  String? createdByEmail,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OrganisationRequestDto() when $default != null:
return $default(_that.id,_that.title,_that.orgType,_that.graduationYear,_that.department,_that.createdBy,_that.createdByMuid,_that.createdByEmail,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrganisationRequestDto extends OrganisationRequestDto {
  const _OrganisationRequestDto({@JsonKey(fromJson: _id) required this.id, this.title = '', this.orgType = '', @JsonKey(fromJson: _intOrNull) this.graduationYear, this.department, this.createdBy, this.createdByMuid, this.createdByEmail, this.createdAt}): super._();
  factory _OrganisationRequestDto.fromJson(Map<String, dynamic> json) => _$OrganisationRequestDtoFromJson(json);

@override@JsonKey(fromJson: _id) final  String id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String orgType;
@override@JsonKey(fromJson: _intOrNull) final  int? graduationYear;
@override final  String? department;
@override final  String? createdBy;
@override final  String? createdByMuid;
@override final  String? createdByEmail;
@override final  String? createdAt;

/// Create a copy of OrganisationRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrganisationRequestDtoCopyWith<_OrganisationRequestDto> get copyWith => __$OrganisationRequestDtoCopyWithImpl<_OrganisationRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrganisationRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrganisationRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.orgType, orgType) || other.orgType == orgType)&&(identical(other.graduationYear, graduationYear) || other.graduationYear == graduationYear)&&(identical(other.department, department) || other.department == department)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdByMuid, createdByMuid) || other.createdByMuid == createdByMuid)&&(identical(other.createdByEmail, createdByEmail) || other.createdByEmail == createdByEmail)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,orgType,graduationYear,department,createdBy,createdByMuid,createdByEmail,createdAt);
}

@override
String toString() {
    return 'OrganisationRequestDto(id: $id, title: $title, orgType: $orgType, graduationYear: $graduationYear, department: $department, createdBy: $createdBy, createdByMuid: $createdByMuid, createdByEmail: $createdByEmail, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OrganisationRequestDtoCopyWith<$Res> implements $OrganisationRequestDtoCopyWith<$Res> {
  factory _$OrganisationRequestDtoCopyWith(_OrganisationRequestDto value, $Res Function(_OrganisationRequestDto) _then) = __$OrganisationRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) String id, String title, String orgType,@JsonKey(fromJson: _intOrNull) int? graduationYear, String? department, String? createdBy, String? createdByMuid, String? createdByEmail, String? createdAt
});




}
/// @nodoc
class __$OrganisationRequestDtoCopyWithImpl<$Res>
    implements _$OrganisationRequestDtoCopyWith<$Res> {
  __$OrganisationRequestDtoCopyWithImpl(this._self, this._then);

  final _OrganisationRequestDto _self;
  final $Res Function(_OrganisationRequestDto) _then;

/// Create a copy of OrganisationRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? orgType = null,Object? graduationYear = freezed,Object? department = freezed,Object? createdBy = freezed,Object? createdByMuid = freezed,Object? createdByEmail = freezed,Object? createdAt = freezed,}) {
  return _then(_OrganisationRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,orgType: null == orgType ? _self.orgType : orgType // ignore: cast_nullable_to_non_nullable
as String,graduationYear: freezed == graduationYear ? _self.graduationYear : graduationYear // ignore: cast_nullable_to_non_nullable
as int?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdByMuid: freezed == createdByMuid ? _self.createdByMuid : createdByMuid // ignore: cast_nullable_to_non_nullable
as String?,createdByEmail: freezed == createdByEmail ? _self.createdByEmail : createdByEmail // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IgRequestDto {

@JsonKey(fromJson: _id) String get id; String get name; String? get code; String? get category; String? get about; String? get requesterName; String? get requesterMuid; String? get createdBy; String? get companyName; String? get createdAt;
/// Create a copy of IgRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IgRequestDtoCopyWith<IgRequestDto> get copyWith => _$IgRequestDtoCopyWithImpl<IgRequestDto>(this as IgRequestDto, _$identity);

  /// Serializes this IgRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IgRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IgRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.about, _this.about) || other.about == _this.about)&&(identical(other.requesterName, _this.requesterName) || other.requesterName == _this.requesterName)&&(identical(other.requesterMuid, _this.requesterMuid) || other.requesterMuid == _this.requesterMuid)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IgRequestDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.code,_this.category,_this.about,_this.requesterName,_this.requesterMuid,_this.createdBy,_this.companyName,_this.createdAt);
}

@override
String toString() {
  final _this = this as IgRequestDto;
  return 'IgRequestDto(id: ${_this.id}, name: ${_this.name}, code: ${_this.code}, category: ${_this.category}, about: ${_this.about}, requesterName: ${_this.requesterName}, requesterMuid: ${_this.requesterMuid}, createdBy: ${_this.createdBy}, companyName: ${_this.companyName}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $IgRequestDtoCopyWith<$Res>  {
  factory $IgRequestDtoCopyWith(IgRequestDto value, $Res Function(IgRequestDto) _then) = _$IgRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) String id, String name, String? code, String? category, String? about, String? requesterName, String? requesterMuid, String? createdBy, String? companyName, String? createdAt
});




}
/// @nodoc
class _$IgRequestDtoCopyWithImpl<$Res>
    implements $IgRequestDtoCopyWith<$Res> {
  _$IgRequestDtoCopyWithImpl(this._self, this._then);

  final IgRequestDto _self;
  final $Res Function(IgRequestDto) _then;

/// Create a copy of IgRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? code = freezed,Object? category = freezed,Object? about = freezed,Object? requesterName = freezed,Object? requesterMuid = freezed,Object? createdBy = freezed,Object? companyName = freezed,Object? createdAt = freezed,}) {
  return _then(IgRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String?,requesterName: freezed == requesterName ? _self.requesterName : requesterName // ignore: cast_nullable_to_non_nullable
as String?,requesterMuid: freezed == requesterMuid ? _self.requesterMuid : requesterMuid // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IgRequestDto].
extension IgRequestDtoPatterns on IgRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IgRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IgRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IgRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _IgRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IgRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _IgRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String name,  String? code,  String? category,  String? about,  String? requesterName,  String? requesterMuid,  String? createdBy,  String? companyName,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IgRequestDto() when $default != null:
return $default(_that.id,_that.name,_that.code,_that.category,_that.about,_that.requesterName,_that.requesterMuid,_that.createdBy,_that.companyName,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String name,  String? code,  String? category,  String? about,  String? requesterName,  String? requesterMuid,  String? createdBy,  String? companyName,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _IgRequestDto():
return $default(_that.id,_that.name,_that.code,_that.category,_that.about,_that.requesterName,_that.requesterMuid,_that.createdBy,_that.companyName,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  String id,  String name,  String? code,  String? category,  String? about,  String? requesterName,  String? requesterMuid,  String? createdBy,  String? companyName,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _IgRequestDto() when $default != null:
return $default(_that.id,_that.name,_that.code,_that.category,_that.about,_that.requesterName,_that.requesterMuid,_that.createdBy,_that.companyName,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IgRequestDto extends IgRequestDto {
  const _IgRequestDto({@JsonKey(fromJson: _id) required this.id, this.name = '', this.code, this.category, this.about, this.requesterName, this.requesterMuid, this.createdBy, this.companyName, this.createdAt}): super._();
  factory _IgRequestDto.fromJson(Map<String, dynamic> json) => _$IgRequestDtoFromJson(json);

@override@JsonKey(fromJson: _id) final  String id;
@override@JsonKey() final  String name;
@override final  String? code;
@override final  String? category;
@override final  String? about;
@override final  String? requesterName;
@override final  String? requesterMuid;
@override final  String? createdBy;
@override final  String? companyName;
@override final  String? createdAt;

/// Create a copy of IgRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IgRequestDtoCopyWith<_IgRequestDto> get copyWith => __$IgRequestDtoCopyWithImpl<_IgRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IgRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IgRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code)&&(identical(other.category, category) || other.category == category)&&(identical(other.about, about) || other.about == about)&&(identical(other.requesterName, requesterName) || other.requesterName == requesterName)&&(identical(other.requesterMuid, requesterMuid) || other.requesterMuid == requesterMuid)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,code,category,about,requesterName,requesterMuid,createdBy,companyName,createdAt);
}

@override
String toString() {
    return 'IgRequestDto(id: $id, name: $name, code: $code, category: $category, about: $about, requesterName: $requesterName, requesterMuid: $requesterMuid, createdBy: $createdBy, companyName: $companyName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$IgRequestDtoCopyWith<$Res> implements $IgRequestDtoCopyWith<$Res> {
  factory _$IgRequestDtoCopyWith(_IgRequestDto value, $Res Function(_IgRequestDto) _then) = __$IgRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) String id, String name, String? code, String? category, String? about, String? requesterName, String? requesterMuid, String? createdBy, String? companyName, String? createdAt
});




}
/// @nodoc
class __$IgRequestDtoCopyWithImpl<$Res>
    implements _$IgRequestDtoCopyWith<$Res> {
  __$IgRequestDtoCopyWithImpl(this._self, this._then);

  final _IgRequestDto _self;
  final $Res Function(_IgRequestDto) _then;

/// Create a copy of IgRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? code = freezed,Object? category = freezed,Object? about = freezed,Object? requesterName = freezed,Object? requesterMuid = freezed,Object? createdBy = freezed,Object? companyName = freezed,Object? createdAt = freezed,}) {
  return _then(_IgRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String?,requesterName: freezed == requesterName ? _self.requesterName : requesterName // ignore: cast_nullable_to_non_nullable
as String?,requesterMuid: freezed == requesterMuid ? _self.requesterMuid : requesterMuid // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrganisationOptionDto {

@JsonKey(fromJson: _id) String get id; String get title; String? get district; String? get state;
/// Create a copy of OrganisationOptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrganisationOptionDtoCopyWith<OrganisationOptionDto> get copyWith => _$OrganisationOptionDtoCopyWithImpl<OrganisationOptionDto>(this as OrganisationOptionDto, _$identity);

  /// Serializes this OrganisationOptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrganisationOptionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrganisationOptionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.district, _this.district) || other.district == _this.district)&&(identical(other.state, _this.state) || other.state == _this.state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrganisationOptionDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.district,_this.state);
}

@override
String toString() {
  final _this = this as OrganisationOptionDto;
  return 'OrganisationOptionDto(id: ${_this.id}, title: ${_this.title}, district: ${_this.district}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $OrganisationOptionDtoCopyWith<$Res>  {
  factory $OrganisationOptionDtoCopyWith(OrganisationOptionDto value, $Res Function(OrganisationOptionDto) _then) = _$OrganisationOptionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _id) String id, String title, String? district, String? state
});




}
/// @nodoc
class _$OrganisationOptionDtoCopyWithImpl<$Res>
    implements $OrganisationOptionDtoCopyWith<$Res> {
  _$OrganisationOptionDtoCopyWithImpl(this._self, this._then);

  final OrganisationOptionDto _self;
  final $Res Function(OrganisationOptionDto) _then;

/// Create a copy of OrganisationOptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? district = freezed,Object? state = freezed,}) {
  return _then(OrganisationOptionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrganisationOptionDto].
extension OrganisationOptionDtoPatterns on OrganisationOptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrganisationOptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrganisationOptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrganisationOptionDto value)  $default,){
final _that = this;
switch (_that) {
case _OrganisationOptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrganisationOptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrganisationOptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String title,  String? district,  String? state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrganisationOptionDto() when $default != null:
return $default(_that.id,_that.title,_that.district,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _id)  String id,  String title,  String? district,  String? state)  $default,) {final _that = this;
switch (_that) {
case _OrganisationOptionDto():
return $default(_that.id,_that.title,_that.district,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _id)  String id,  String title,  String? district,  String? state)?  $default,) {final _that = this;
switch (_that) {
case _OrganisationOptionDto() when $default != null:
return $default(_that.id,_that.title,_that.district,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrganisationOptionDto extends OrganisationOptionDto {
  const _OrganisationOptionDto({@JsonKey(fromJson: _id) required this.id, this.title = '', this.district, this.state}): super._();
  factory _OrganisationOptionDto.fromJson(Map<String, dynamic> json) => _$OrganisationOptionDtoFromJson(json);

@override@JsonKey(fromJson: _id) final  String id;
@override@JsonKey() final  String title;
@override final  String? district;
@override final  String? state;

/// Create a copy of OrganisationOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrganisationOptionDtoCopyWith<_OrganisationOptionDto> get copyWith => __$OrganisationOptionDtoCopyWithImpl<_OrganisationOptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrganisationOptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrganisationOptionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.district, district) || other.district == district)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,district,state);
}

@override
String toString() {
    return 'OrganisationOptionDto(id: $id, title: $title, district: $district, state: $state)';
}


}

/// @nodoc
abstract mixin class _$OrganisationOptionDtoCopyWith<$Res> implements $OrganisationOptionDtoCopyWith<$Res> {
  factory _$OrganisationOptionDtoCopyWith(_OrganisationOptionDto value, $Res Function(_OrganisationOptionDto) _then) = __$OrganisationOptionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _id) String id, String title, String? district, String? state
});




}
/// @nodoc
class __$OrganisationOptionDtoCopyWithImpl<$Res>
    implements _$OrganisationOptionDtoCopyWith<$Res> {
  __$OrganisationOptionDtoCopyWithImpl(this._self, this._then);

  final _OrganisationOptionDto _self;
  final $Res Function(_OrganisationOptionDto) _then;

/// Create a copy of OrganisationOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? district = freezed,Object? state = freezed,}) {
  return _then(_OrganisationOptionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
