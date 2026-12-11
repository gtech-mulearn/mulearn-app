// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_member_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminMemberRowDto {

 String get id; String get fullName; String get muid; int? get karma; String? get level;
/// Create a copy of AdminMemberRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminMemberRowDtoCopyWith<AdminMemberRowDto> get copyWith => _$AdminMemberRowDtoCopyWithImpl<AdminMemberRowDto>(this as AdminMemberRowDto, _$identity);

  /// Serializes this AdminMemberRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminMemberRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminMemberRowDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminMemberRowDto;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.muid,_this.karma,_this.level);
}

@override
String toString() {
  final _this = this as AdminMemberRowDto;
  return 'AdminMemberRowDto(id: ${_this.id}, fullName: ${_this.fullName}, muid: ${_this.muid}, karma: ${_this.karma}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AdminMemberRowDtoCopyWith<$Res>  {
  factory $AdminMemberRowDtoCopyWith(AdminMemberRowDto value, $Res Function(AdminMemberRowDto) _then) = _$AdminMemberRowDtoCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String muid, int? karma, String? level
});




}
/// @nodoc
class _$AdminMemberRowDtoCopyWithImpl<$Res>
    implements $AdminMemberRowDtoCopyWith<$Res> {
  _$AdminMemberRowDtoCopyWithImpl(this._self, this._then);

  final AdminMemberRowDto _self;
  final $Res Function(AdminMemberRowDto) _then;

/// Create a copy of AdminMemberRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? muid = null,Object? karma = freezed,Object? level = freezed,}) {
  return _then(AdminMemberRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminMemberRowDto].
extension AdminMemberRowDtoPatterns on AdminMemberRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminMemberRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminMemberRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminMemberRowDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminMemberRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminMemberRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminMemberRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fullName,  String muid,  int? karma,  String? level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminMemberRowDto() when $default != null:
return $default(_that.id,_that.fullName,_that.muid,_that.karma,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fullName,  String muid,  int? karma,  String? level)  $default,) {final _that = this;
switch (_that) {
case _AdminMemberRowDto():
return $default(_that.id,_that.fullName,_that.muid,_that.karma,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fullName,  String muid,  int? karma,  String? level)?  $default,) {final _that = this;
switch (_that) {
case _AdminMemberRowDto() when $default != null:
return $default(_that.id,_that.fullName,_that.muid,_that.karma,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminMemberRowDto extends AdminMemberRowDto {
  const _AdminMemberRowDto({required this.id, this.fullName = '', this.muid = '', this.karma, this.level}): super._();
  factory _AdminMemberRowDto.fromJson(Map<String, dynamic> json) => _$AdminMemberRowDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String fullName;
@override@JsonKey() final  String muid;
@override final  int? karma;
@override final  String? level;

/// Create a copy of AdminMemberRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminMemberRowDtoCopyWith<_AdminMemberRowDto> get copyWith => __$AdminMemberRowDtoCopyWithImpl<_AdminMemberRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminMemberRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminMemberRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,muid,karma,level);
}

@override
String toString() {
    return 'AdminMemberRowDto(id: $id, fullName: $fullName, muid: $muid, karma: $karma, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AdminMemberRowDtoCopyWith<$Res> implements $AdminMemberRowDtoCopyWith<$Res> {
  factory _$AdminMemberRowDtoCopyWith(_AdminMemberRowDto value, $Res Function(_AdminMemberRowDto) _then) = __$AdminMemberRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String muid, int? karma, String? level
});




}
/// @nodoc
class __$AdminMemberRowDtoCopyWithImpl<$Res>
    implements _$AdminMemberRowDtoCopyWith<$Res> {
  __$AdminMemberRowDtoCopyWithImpl(this._self, this._then);

  final _AdminMemberRowDto _self;
  final $Res Function(_AdminMemberRowDto) _then;

/// Create a copy of AdminMemberRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? muid = null,Object? karma = freezed,Object? level = freezed,}) {
  return _then(_AdminMemberRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MemberDetailDto {

 String get userId; String get fullName; String get email; List<String> get role;
/// Create a copy of MemberDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberDetailDtoCopyWith<MemberDetailDto> get copyWith => _$MemberDetailDtoCopyWithImpl<MemberDetailDto>(this as MemberDetailDto, _$identity);

  /// Serializes this MemberDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemberDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberDetailDto&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.email, _this.email) || other.email == _this.email)&&const DeepCollectionEquality().equals(other.role, _this.role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemberDetailDto;
  return Object.hash(runtimeType,_this.userId,_this.fullName,_this.email,const DeepCollectionEquality().hash(_this.role));
}

@override
String toString() {
  final _this = this as MemberDetailDto;
  return 'MemberDetailDto(userId: ${_this.userId}, fullName: ${_this.fullName}, email: ${_this.email}, role: ${_this.role})';
}


}

/// @nodoc
abstract mixin class $MemberDetailDtoCopyWith<$Res>  {
  factory $MemberDetailDtoCopyWith(MemberDetailDto value, $Res Function(MemberDetailDto) _then) = _$MemberDetailDtoCopyWithImpl;
@useResult
$Res call({
 String userId, String fullName, String email, List<String> role
});




}
/// @nodoc
class _$MemberDetailDtoCopyWithImpl<$Res>
    implements $MemberDetailDtoCopyWith<$Res> {
  _$MemberDetailDtoCopyWithImpl(this._self, this._then);

  final MemberDetailDto _self;
  final $Res Function(MemberDetailDto) _then;

/// Create a copy of MemberDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? fullName = null,Object? email = null,Object? role = null,}) {
  return _then(MemberDetailDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberDetailDto].
extension MemberDetailDtoPatterns on MemberDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String fullName,  String email,  List<String> role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberDetailDto() when $default != null:
return $default(_that.userId,_that.fullName,_that.email,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String fullName,  String email,  List<String> role)  $default,) {final _that = this;
switch (_that) {
case _MemberDetailDto():
return $default(_that.userId,_that.fullName,_that.email,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String fullName,  String email,  List<String> role)?  $default,) {final _that = this;
switch (_that) {
case _MemberDetailDto() when $default != null:
return $default(_that.userId,_that.fullName,_that.email,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberDetailDto implements MemberDetailDto {
  const _MemberDetailDto({required this.userId, this.fullName = '', this.email = '',  List<String> role = const <String>[]}): _role = role;
  factory _MemberDetailDto.fromJson(Map<String, dynamic> json) => _$MemberDetailDtoFromJson(json);

@override final  String userId;
@override@JsonKey() final  String fullName;
@override@JsonKey() final  String email;
 final  List<String> _role;
@override@JsonKey() List<String> get role {
  if (_role is EqualUnmodifiableListView) return _role;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_role);
}


/// Create a copy of MemberDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberDetailDtoCopyWith<_MemberDetailDto> get copyWith => __$MemberDetailDtoCopyWithImpl<_MemberDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberDetailDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.role, _role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,fullName,email,const DeepCollectionEquality().hash(_role));
}

@override
String toString() {
    return 'MemberDetailDto(userId: $userId, fullName: $fullName, email: $email, role: $role)';
}


}

/// @nodoc
abstract mixin class _$MemberDetailDtoCopyWith<$Res> implements $MemberDetailDtoCopyWith<$Res> {
  factory _$MemberDetailDtoCopyWith(_MemberDetailDto value, $Res Function(_MemberDetailDto) _then) = __$MemberDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 String userId, String fullName, String email, List<String> role
});




}
/// @nodoc
class __$MemberDetailDtoCopyWithImpl<$Res>
    implements _$MemberDetailDtoCopyWith<$Res> {
  __$MemberDetailDtoCopyWithImpl(this._self, this._then);

  final _MemberDetailDto _self;
  final $Res Function(_MemberDetailDto) _then;

/// Create a copy of MemberDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? fullName = null,Object? email = null,Object? role = null,}) {
  return _then(_MemberDetailDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self._role : role // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PendingRoleLinkDto {

 String get userId; String get roleId; bool get verified;
/// Create a copy of PendingRoleLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingRoleLinkDtoCopyWith<PendingRoleLinkDto> get copyWith => _$PendingRoleLinkDtoCopyWithImpl<PendingRoleLinkDto>(this as PendingRoleLinkDto, _$identity);

  /// Serializes this PendingRoleLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingRoleLinkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingRoleLinkDto&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.roleId, _this.roleId) || other.roleId == _this.roleId)&&(identical(other.verified, _this.verified) || other.verified == _this.verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingRoleLinkDto;
  return Object.hash(runtimeType,_this.userId,_this.roleId,_this.verified);
}

@override
String toString() {
  final _this = this as PendingRoleLinkDto;
  return 'PendingRoleLinkDto(userId: ${_this.userId}, roleId: ${_this.roleId}, verified: ${_this.verified})';
}


}

/// @nodoc
abstract mixin class $PendingRoleLinkDtoCopyWith<$Res>  {
  factory $PendingRoleLinkDtoCopyWith(PendingRoleLinkDto value, $Res Function(PendingRoleLinkDto) _then) = _$PendingRoleLinkDtoCopyWithImpl;
@useResult
$Res call({
 String userId, String roleId, bool verified
});




}
/// @nodoc
class _$PendingRoleLinkDtoCopyWithImpl<$Res>
    implements $PendingRoleLinkDtoCopyWith<$Res> {
  _$PendingRoleLinkDtoCopyWithImpl(this._self, this._then);

  final PendingRoleLinkDto _self;
  final $Res Function(PendingRoleLinkDto) _then;

/// Create a copy of PendingRoleLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? roleId = null,Object? verified = null,}) {
  return _then(PendingRoleLinkDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingRoleLinkDto].
extension PendingRoleLinkDtoPatterns on PendingRoleLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingRoleLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingRoleLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingRoleLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _PendingRoleLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingRoleLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _PendingRoleLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String roleId,  bool verified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingRoleLinkDto() when $default != null:
return $default(_that.userId,_that.roleId,_that.verified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String roleId,  bool verified)  $default,) {final _that = this;
switch (_that) {
case _PendingRoleLinkDto():
return $default(_that.userId,_that.roleId,_that.verified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String roleId,  bool verified)?  $default,) {final _that = this;
switch (_that) {
case _PendingRoleLinkDto() when $default != null:
return $default(_that.userId,_that.roleId,_that.verified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingRoleLinkDto implements PendingRoleLinkDto {
  const _PendingRoleLinkDto({this.userId = '', this.roleId = '', this.verified = false});
  factory _PendingRoleLinkDto.fromJson(Map<String, dynamic> json) => _$PendingRoleLinkDtoFromJson(json);

@override@JsonKey() final  String userId;
@override@JsonKey() final  String roleId;
@override@JsonKey() final  bool verified;

/// Create a copy of PendingRoleLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingRoleLinkDtoCopyWith<_PendingRoleLinkDto> get copyWith => __$PendingRoleLinkDtoCopyWithImpl<_PendingRoleLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingRoleLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingRoleLinkDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,roleId,verified);
}

@override
String toString() {
    return 'PendingRoleLinkDto(userId: $userId, roleId: $roleId, verified: $verified)';
}


}

/// @nodoc
abstract mixin class _$PendingRoleLinkDtoCopyWith<$Res> implements $PendingRoleLinkDtoCopyWith<$Res> {
  factory _$PendingRoleLinkDtoCopyWith(_PendingRoleLinkDto value, $Res Function(_PendingRoleLinkDto) _then) = __$PendingRoleLinkDtoCopyWithImpl;
@override @useResult
$Res call({
 String userId, String roleId, bool verified
});




}
/// @nodoc
class __$PendingRoleLinkDtoCopyWithImpl<$Res>
    implements _$PendingRoleLinkDtoCopyWith<$Res> {
  __$PendingRoleLinkDtoCopyWithImpl(this._self, this._then);

  final _PendingRoleLinkDto _self;
  final $Res Function(_PendingRoleLinkDto) _then;

/// Create a copy of PendingRoleLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? roleId = null,Object? verified = null,}) {
  return _then(_PendingRoleLinkDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AdminRoleDto {

 String get id; String get title;
/// Create a copy of AdminRoleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminRoleDtoCopyWith<AdminRoleDto> get copyWith => _$AdminRoleDtoCopyWithImpl<AdminRoleDto>(this as AdminRoleDto, _$identity);

  /// Serializes this AdminRoleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminRoleDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminRoleDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminRoleDto;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as AdminRoleDto;
  return 'AdminRoleDto(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $AdminRoleDtoCopyWith<$Res>  {
  factory $AdminRoleDtoCopyWith(AdminRoleDto value, $Res Function(AdminRoleDto) _then) = _$AdminRoleDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class _$AdminRoleDtoCopyWithImpl<$Res>
    implements $AdminRoleDtoCopyWith<$Res> {
  _$AdminRoleDtoCopyWithImpl(this._self, this._then);

  final AdminRoleDto _self;
  final $Res Function(AdminRoleDto) _then;

/// Create a copy of AdminRoleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(AdminRoleDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminRoleDto].
extension AdminRoleDtoPatterns on AdminRoleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminRoleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminRoleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminRoleDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminRoleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminRoleDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminRoleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminRoleDto() when $default != null:
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title)  $default,) {final _that = this;
switch (_that) {
case _AdminRoleDto():
return $default(_that.id,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title)?  $default,) {final _that = this;
switch (_that) {
case _AdminRoleDto() when $default != null:
return $default(_that.id,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminRoleDto extends AdminRoleDto {
  const _AdminRoleDto({required this.id, this.title = ''}): super._();
  factory _AdminRoleDto.fromJson(Map<String, dynamic> json) => _$AdminRoleDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String title;

/// Create a copy of AdminRoleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminRoleDtoCopyWith<_AdminRoleDto> get copyWith => __$AdminRoleDtoCopyWithImpl<_AdminRoleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminRoleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminRoleDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'AdminRoleDto(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$AdminRoleDtoCopyWith<$Res> implements $AdminRoleDtoCopyWith<$Res> {
  factory _$AdminRoleDtoCopyWith(_AdminRoleDto value, $Res Function(_AdminRoleDto) _then) = __$AdminRoleDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class __$AdminRoleDtoCopyWithImpl<$Res>
    implements _$AdminRoleDtoCopyWith<$Res> {
  __$AdminRoleDtoCopyWithImpl(this._self, this._then);

  final _AdminRoleDto _self;
  final $Res Function(_AdminRoleDto) _then;

/// Create a copy of AdminRoleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_AdminRoleDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MemberOrganisationDto {

 String get id; String get title; String? get code; String? get orgType;
/// Create a copy of MemberOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberOrganisationDtoCopyWith<MemberOrganisationDto> get copyWith => _$MemberOrganisationDtoCopyWithImpl<MemberOrganisationDto>(this as MemberOrganisationDto, _$identity);

  /// Serializes this MemberOrganisationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemberOrganisationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberOrganisationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.orgType, _this.orgType) || other.orgType == _this.orgType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemberOrganisationDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.orgType);
}

@override
String toString() {
  final _this = this as MemberOrganisationDto;
  return 'MemberOrganisationDto(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, orgType: ${_this.orgType})';
}


}

/// @nodoc
abstract mixin class $MemberOrganisationDtoCopyWith<$Res>  {
  factory $MemberOrganisationDtoCopyWith(MemberOrganisationDto value, $Res Function(MemberOrganisationDto) _then) = _$MemberOrganisationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? code, String? orgType
});




}
/// @nodoc
class _$MemberOrganisationDtoCopyWithImpl<$Res>
    implements $MemberOrganisationDtoCopyWith<$Res> {
  _$MemberOrganisationDtoCopyWithImpl(this._self, this._then);

  final MemberOrganisationDto _self;
  final $Res Function(MemberOrganisationDto) _then;

/// Create a copy of MemberOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = freezed,Object? orgType = freezed,}) {
  return _then(MemberOrganisationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,orgType: freezed == orgType ? _self.orgType : orgType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberOrganisationDto].
extension MemberOrganisationDtoPatterns on MemberOrganisationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberOrganisationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberOrganisationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberOrganisationDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberOrganisationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberOrganisationDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberOrganisationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? code,  String? orgType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberOrganisationDto() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.orgType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? code,  String? orgType)  $default,) {final _that = this;
switch (_that) {
case _MemberOrganisationDto():
return $default(_that.id,_that.title,_that.code,_that.orgType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? code,  String? orgType)?  $default,) {final _that = this;
switch (_that) {
case _MemberOrganisationDto() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.orgType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberOrganisationDto extends MemberOrganisationDto {
  const _MemberOrganisationDto({required this.id, this.title = '', this.code, this.orgType}): super._();
  factory _MemberOrganisationDto.fromJson(Map<String, dynamic> json) => _$MemberOrganisationDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String title;
@override final  String? code;
@override final  String? orgType;

/// Create a copy of MemberOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberOrganisationDtoCopyWith<_MemberOrganisationDto> get copyWith => __$MemberOrganisationDtoCopyWithImpl<_MemberOrganisationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberOrganisationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberOrganisationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.orgType, orgType) || other.orgType == orgType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,orgType);
}

@override
String toString() {
    return 'MemberOrganisationDto(id: $id, title: $title, code: $code, orgType: $orgType)';
}


}

/// @nodoc
abstract mixin class _$MemberOrganisationDtoCopyWith<$Res> implements $MemberOrganisationDtoCopyWith<$Res> {
  factory _$MemberOrganisationDtoCopyWith(_MemberOrganisationDto value, $Res Function(_MemberOrganisationDto) _then) = __$MemberOrganisationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? code, String? orgType
});




}
/// @nodoc
class __$MemberOrganisationDtoCopyWithImpl<$Res>
    implements _$MemberOrganisationDtoCopyWith<$Res> {
  __$MemberOrganisationDtoCopyWithImpl(this._self, this._then);

  final _MemberOrganisationDto _self;
  final $Res Function(_MemberOrganisationDto) _then;

/// Create a copy of MemberOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = freezed,Object? orgType = freezed,}) {
  return _then(_MemberOrganisationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,orgType: freezed == orgType ? _self.orgType : orgType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MemberInterestGroupDto {

 String get name;
/// Create a copy of MemberInterestGroupDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberInterestGroupDtoCopyWith<MemberInterestGroupDto> get copyWith => _$MemberInterestGroupDtoCopyWithImpl<MemberInterestGroupDto>(this as MemberInterestGroupDto, _$identity);

  /// Serializes this MemberInterestGroupDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemberInterestGroupDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberInterestGroupDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemberInterestGroupDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as MemberInterestGroupDto;
  return 'MemberInterestGroupDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $MemberInterestGroupDtoCopyWith<$Res>  {
  factory $MemberInterestGroupDtoCopyWith(MemberInterestGroupDto value, $Res Function(MemberInterestGroupDto) _then) = _$MemberInterestGroupDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$MemberInterestGroupDtoCopyWithImpl<$Res>
    implements $MemberInterestGroupDtoCopyWith<$Res> {
  _$MemberInterestGroupDtoCopyWithImpl(this._self, this._then);

  final MemberInterestGroupDto _self;
  final $Res Function(MemberInterestGroupDto) _then;

/// Create a copy of MemberInterestGroupDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(MemberInterestGroupDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberInterestGroupDto].
extension MemberInterestGroupDtoPatterns on MemberInterestGroupDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberInterestGroupDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberInterestGroupDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberInterestGroupDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberInterestGroupDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberInterestGroupDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberInterestGroupDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberInterestGroupDto() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _MemberInterestGroupDto():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _MemberInterestGroupDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberInterestGroupDto implements MemberInterestGroupDto {
  const _MemberInterestGroupDto({this.name = ''});
  factory _MemberInterestGroupDto.fromJson(Map<String, dynamic> json) => _$MemberInterestGroupDtoFromJson(json);

@override@JsonKey() final  String name;

/// Create a copy of MemberInterestGroupDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberInterestGroupDtoCopyWith<_MemberInterestGroupDto> get copyWith => __$MemberInterestGroupDtoCopyWithImpl<_MemberInterestGroupDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberInterestGroupDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberInterestGroupDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'MemberInterestGroupDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$MemberInterestGroupDtoCopyWith<$Res> implements $MemberInterestGroupDtoCopyWith<$Res> {
  factory _$MemberInterestGroupDtoCopyWith(_MemberInterestGroupDto value, $Res Function(_MemberInterestGroupDto) _then) = __$MemberInterestGroupDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$MemberInterestGroupDtoCopyWithImpl<$Res>
    implements _$MemberInterestGroupDtoCopyWith<$Res> {
  __$MemberInterestGroupDtoCopyWithImpl(this._self, this._then);

  final _MemberInterestGroupDto _self;
  final $Res Function(_MemberInterestGroupDto) _then;

/// Create a copy of MemberInterestGroupDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_MemberInterestGroupDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MemberSearchRowDto {

 String get id; List<MemberOrganisationDto> get organizations; List<MemberInterestGroupDto> get interestGroups;
/// Create a copy of MemberSearchRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSearchRowDtoCopyWith<MemberSearchRowDto> get copyWith => _$MemberSearchRowDtoCopyWithImpl<MemberSearchRowDto>(this as MemberSearchRowDto, _$identity);

  /// Serializes this MemberSearchRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemberSearchRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSearchRowDto&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.organizations, _this.organizations)&&const DeepCollectionEquality().equals(other.interestGroups, _this.interestGroups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemberSearchRowDto;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.organizations),const DeepCollectionEquality().hash(_this.interestGroups));
}

@override
String toString() {
  final _this = this as MemberSearchRowDto;
  return 'MemberSearchRowDto(id: ${_this.id}, organizations: ${_this.organizations}, interestGroups: ${_this.interestGroups})';
}


}

/// @nodoc
abstract mixin class $MemberSearchRowDtoCopyWith<$Res>  {
  factory $MemberSearchRowDtoCopyWith(MemberSearchRowDto value, $Res Function(MemberSearchRowDto) _then) = _$MemberSearchRowDtoCopyWithImpl;
@useResult
$Res call({
 String id, List<MemberOrganisationDto> organizations, List<MemberInterestGroupDto> interestGroups
});




}
/// @nodoc
class _$MemberSearchRowDtoCopyWithImpl<$Res>
    implements $MemberSearchRowDtoCopyWith<$Res> {
  _$MemberSearchRowDtoCopyWithImpl(this._self, this._then);

  final MemberSearchRowDto _self;
  final $Res Function(MemberSearchRowDto) _then;

/// Create a copy of MemberSearchRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? organizations = null,Object? interestGroups = null,}) {
  return _then(MemberSearchRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,organizations: null == organizations ? _self.organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<MemberOrganisationDto>,interestGroups: null == interestGroups ? _self.interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<MemberInterestGroupDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberSearchRowDto].
extension MemberSearchRowDtoPatterns on MemberSearchRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSearchRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSearchRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSearchRowDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberSearchRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSearchRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSearchRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<MemberOrganisationDto> organizations,  List<MemberInterestGroupDto> interestGroups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSearchRowDto() when $default != null:
return $default(_that.id,_that.organizations,_that.interestGroups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<MemberOrganisationDto> organizations,  List<MemberInterestGroupDto> interestGroups)  $default,) {final _that = this;
switch (_that) {
case _MemberSearchRowDto():
return $default(_that.id,_that.organizations,_that.interestGroups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<MemberOrganisationDto> organizations,  List<MemberInterestGroupDto> interestGroups)?  $default,) {final _that = this;
switch (_that) {
case _MemberSearchRowDto() when $default != null:
return $default(_that.id,_that.organizations,_that.interestGroups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberSearchRowDto extends MemberSearchRowDto {
  const _MemberSearchRowDto({required this.id,  List<MemberOrganisationDto> organizations = const <MemberOrganisationDto>[],  List<MemberInterestGroupDto> interestGroups = const <MemberInterestGroupDto>[]}): _organizations = organizations,_interestGroups = interestGroups,super._();
  factory _MemberSearchRowDto.fromJson(Map<String, dynamic> json) => _$MemberSearchRowDtoFromJson(json);

@override final  String id;
 final  List<MemberOrganisationDto> _organizations;
@override@JsonKey() List<MemberOrganisationDto> get organizations {
  if (_organizations is EqualUnmodifiableListView) return _organizations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_organizations);
}

 final  List<MemberInterestGroupDto> _interestGroups;
@override@JsonKey() List<MemberInterestGroupDto> get interestGroups {
  if (_interestGroups is EqualUnmodifiableListView) return _interestGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interestGroups);
}


/// Create a copy of MemberSearchRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSearchRowDtoCopyWith<_MemberSearchRowDto> get copyWith => __$MemberSearchRowDtoCopyWithImpl<_MemberSearchRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberSearchRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSearchRowDto&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.organizations, _organizations)&&const DeepCollectionEquality().equals(other.interestGroups, _interestGroups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_organizations),const DeepCollectionEquality().hash(_interestGroups));
}

@override
String toString() {
    return 'MemberSearchRowDto(id: $id, organizations: $organizations, interestGroups: $interestGroups)';
}


}

/// @nodoc
abstract mixin class _$MemberSearchRowDtoCopyWith<$Res> implements $MemberSearchRowDtoCopyWith<$Res> {
  factory _$MemberSearchRowDtoCopyWith(_MemberSearchRowDto value, $Res Function(_MemberSearchRowDto) _then) = __$MemberSearchRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, List<MemberOrganisationDto> organizations, List<MemberInterestGroupDto> interestGroups
});




}
/// @nodoc
class __$MemberSearchRowDtoCopyWithImpl<$Res>
    implements _$MemberSearchRowDtoCopyWith<$Res> {
  __$MemberSearchRowDtoCopyWithImpl(this._self, this._then);

  final _MemberSearchRowDto _self;
  final $Res Function(_MemberSearchRowDto) _then;

/// Create a copy of MemberSearchRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? organizations = null,Object? interestGroups = null,}) {
  return _then(_MemberSearchRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,organizations: null == organizations ? _self._organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<MemberOrganisationDto>,interestGroups: null == interestGroups ? _self._interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<MemberInterestGroupDto>,
  ));
}


}

// dart format on
