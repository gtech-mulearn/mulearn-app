// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminMemberRow {

 String get id; String get fullName; String get muid; int? get karma;/// The API's level name ("lvl3").
 String? get level;
/// Create a copy of AdminMemberRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminMemberRowCopyWith<AdminMemberRow> get copyWith => _$AdminMemberRowCopyWithImpl<AdminMemberRow>(this as AdminMemberRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminMemberRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminMemberRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as AdminMemberRow;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.muid,_this.karma,_this.level);
}

@override
String toString() {
  final _this = this as AdminMemberRow;
  return 'AdminMemberRow(id: ${_this.id}, fullName: ${_this.fullName}, muid: ${_this.muid}, karma: ${_this.karma}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AdminMemberRowCopyWith<$Res>  {
  factory $AdminMemberRowCopyWith(AdminMemberRow value, $Res Function(AdminMemberRow) _then) = _$AdminMemberRowCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String muid, int? karma, String? level
});




}
/// @nodoc
class _$AdminMemberRowCopyWithImpl<$Res>
    implements $AdminMemberRowCopyWith<$Res> {
  _$AdminMemberRowCopyWithImpl(this._self, this._then);

  final AdminMemberRow _self;
  final $Res Function(AdminMemberRow) _then;

/// Create a copy of AdminMemberRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? muid = null,Object? karma = freezed,Object? level = freezed,}) {
  return _then(AdminMemberRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminMemberRow].
extension AdminMemberRowPatterns on AdminMemberRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminMemberRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminMemberRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminMemberRow value)  $default,){
final _that = this;
switch (_that) {
case _AdminMemberRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminMemberRow value)?  $default,){
final _that = this;
switch (_that) {
case _AdminMemberRow() when $default != null:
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
case _AdminMemberRow() when $default != null:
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
case _AdminMemberRow():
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
case _AdminMemberRow() when $default != null:
return $default(_that.id,_that.fullName,_that.muid,_that.karma,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _AdminMemberRow extends AdminMemberRow {
  const _AdminMemberRow({required this.id, required this.fullName, required this.muid, this.karma, this.level}): super._();
  

@override final  String id;
@override final  String fullName;
@override final  String muid;
@override final  int? karma;
/// The API's level name ("lvl3").
@override final  String? level;

/// Create a copy of AdminMemberRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminMemberRowCopyWith<_AdminMemberRow> get copyWith => __$AdminMemberRowCopyWithImpl<_AdminMemberRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminMemberRow&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,muid,karma,level);
}

@override
String toString() {
    return 'AdminMemberRow(id: $id, fullName: $fullName, muid: $muid, karma: $karma, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AdminMemberRowCopyWith<$Res> implements $AdminMemberRowCopyWith<$Res> {
  factory _$AdminMemberRowCopyWith(_AdminMemberRow value, $Res Function(_AdminMemberRow) _then) = __$AdminMemberRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String muid, int? karma, String? level
});




}
/// @nodoc
class __$AdminMemberRowCopyWithImpl<$Res>
    implements _$AdminMemberRowCopyWith<$Res> {
  __$AdminMemberRowCopyWithImpl(this._self, this._then);

  final _AdminMemberRow _self;
  final $Res Function(_AdminMemberRow) _then;

/// Create a copy of AdminMemberRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? muid = null,Object? karma = freezed,Object? level = freezed,}) {
  return _then(_AdminMemberRow(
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
mixin _$AdminRole {

 String get id; String get title;
/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminRoleCopyWith<AdminRole> get copyWith => _$AdminRoleCopyWithImpl<AdminRole>(this as AdminRole, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminRole;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminRole&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as AdminRole;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as AdminRole;
  return 'AdminRole(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $AdminRoleCopyWith<$Res>  {
  factory $AdminRoleCopyWith(AdminRole value, $Res Function(AdminRole) _then) = _$AdminRoleCopyWithImpl;
@useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class _$AdminRoleCopyWithImpl<$Res>
    implements $AdminRoleCopyWith<$Res> {
  _$AdminRoleCopyWithImpl(this._self, this._then);

  final AdminRole _self;
  final $Res Function(AdminRole) _then;

/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(AdminRole(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminRole].
extension AdminRolePatterns on AdminRole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminRole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminRole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminRole value)  $default,){
final _that = this;
switch (_that) {
case _AdminRole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminRole value)?  $default,){
final _that = this;
switch (_that) {
case _AdminRole() when $default != null:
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
case _AdminRole() when $default != null:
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
case _AdminRole():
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
case _AdminRole() when $default != null:
return $default(_that.id,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _AdminRole implements AdminRole {
  const _AdminRole({required this.id, required this.title});
  

@override final  String id;
@override final  String title;

/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminRoleCopyWith<_AdminRole> get copyWith => __$AdminRoleCopyWithImpl<_AdminRole>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminRole&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'AdminRole(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$AdminRoleCopyWith<$Res> implements $AdminRoleCopyWith<$Res> {
  factory _$AdminRoleCopyWith(_AdminRole value, $Res Function(_AdminRole) _then) = __$AdminRoleCopyWithImpl;
@override @useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class __$AdminRoleCopyWithImpl<$Res>
    implements _$AdminRoleCopyWith<$Res> {
  __$AdminRoleCopyWithImpl(this._self, this._then);

  final _AdminRole _self;
  final $Res Function(_AdminRole) _then;

/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_AdminRole(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MemberRole {

 String get roleId; bool get verified;
/// Create a copy of MemberRole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberRoleCopyWith<MemberRole> get copyWith => _$MemberRoleCopyWithImpl<MemberRole>(this as MemberRole, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MemberRole;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberRole&&(identical(other.roleId, _this.roleId) || other.roleId == _this.roleId)&&(identical(other.verified, _this.verified) || other.verified == _this.verified));
}


@override
int get hashCode {
  final _this = this as MemberRole;
  return Object.hash(runtimeType,_this.roleId,_this.verified);
}

@override
String toString() {
  final _this = this as MemberRole;
  return 'MemberRole(roleId: ${_this.roleId}, verified: ${_this.verified})';
}


}

/// @nodoc
abstract mixin class $MemberRoleCopyWith<$Res>  {
  factory $MemberRoleCopyWith(MemberRole value, $Res Function(MemberRole) _then) = _$MemberRoleCopyWithImpl;
@useResult
$Res call({
 String roleId, bool verified
});




}
/// @nodoc
class _$MemberRoleCopyWithImpl<$Res>
    implements $MemberRoleCopyWith<$Res> {
  _$MemberRoleCopyWithImpl(this._self, this._then);

  final MemberRole _self;
  final $Res Function(MemberRole) _then;

/// Create a copy of MemberRole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roleId = null,Object? verified = null,}) {
  return _then(MemberRole(
roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberRole].
extension MemberRolePatterns on MemberRole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberRole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberRole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberRole value)  $default,){
final _that = this;
switch (_that) {
case _MemberRole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberRole value)?  $default,){
final _that = this;
switch (_that) {
case _MemberRole() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roleId,  bool verified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberRole() when $default != null:
return $default(_that.roleId,_that.verified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roleId,  bool verified)  $default,) {final _that = this;
switch (_that) {
case _MemberRole():
return $default(_that.roleId,_that.verified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roleId,  bool verified)?  $default,) {final _that = this;
switch (_that) {
case _MemberRole() when $default != null:
return $default(_that.roleId,_that.verified);case _:
  return null;

}
}

}

/// @nodoc


class _MemberRole implements MemberRole {
  const _MemberRole({required this.roleId, required this.verified});
  

@override final  String roleId;
@override final  bool verified;

/// Create a copy of MemberRole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberRoleCopyWith<_MemberRole> get copyWith => __$MemberRoleCopyWithImpl<_MemberRole>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberRole&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.verified, verified) || other.verified == verified));
}


@override
int get hashCode {
    return Object.hash(runtimeType,roleId,verified);
}

@override
String toString() {
    return 'MemberRole(roleId: $roleId, verified: $verified)';
}


}

/// @nodoc
abstract mixin class _$MemberRoleCopyWith<$Res> implements $MemberRoleCopyWith<$Res> {
  factory _$MemberRoleCopyWith(_MemberRole value, $Res Function(_MemberRole) _then) = __$MemberRoleCopyWithImpl;
@override @useResult
$Res call({
 String roleId, bool verified
});




}
/// @nodoc
class __$MemberRoleCopyWithImpl<$Res>
    implements _$MemberRoleCopyWith<$Res> {
  __$MemberRoleCopyWithImpl(this._self, this._then);

  final _MemberRole _self;
  final $Res Function(_MemberRole) _then;

/// Create a copy of MemberRole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roleId = null,Object? verified = null,}) {
  return _then(_MemberRole(
roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AdminMember {

 String get id; String get fullName; String get email; List<MemberRole> get roles; String? get muid; int? get karma; String? get level;
/// Create a copy of AdminMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminMemberCopyWith<AdminMember> get copyWith => _$AdminMemberCopyWithImpl<AdminMember>(this as AdminMember, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.email, _this.email) || other.email == _this.email)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as AdminMember;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.email,const DeepCollectionEquality().hash(_this.roles),_this.muid,_this.karma,_this.level);
}

@override
String toString() {
  final _this = this as AdminMember;
  return 'AdminMember(id: ${_this.id}, fullName: ${_this.fullName}, email: ${_this.email}, roles: ${_this.roles}, muid: ${_this.muid}, karma: ${_this.karma}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AdminMemberCopyWith<$Res>  {
  factory $AdminMemberCopyWith(AdminMember value, $Res Function(AdminMember) _then) = _$AdminMemberCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String email, List<MemberRole> roles, String? muid, int? karma, String? level
});




}
/// @nodoc
class _$AdminMemberCopyWithImpl<$Res>
    implements $AdminMemberCopyWith<$Res> {
  _$AdminMemberCopyWithImpl(this._self, this._then);

  final AdminMember _self;
  final $Res Function(AdminMember) _then;

/// Create a copy of AdminMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? email = null,Object? roles = null,Object? muid = freezed,Object? karma = freezed,Object? level = freezed,}) {
  return _then(AdminMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<MemberRole>,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminMember].
extension AdminMemberPatterns on AdminMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminMember value)  $default,){
final _that = this;
switch (_that) {
case _AdminMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminMember value)?  $default,){
final _that = this;
switch (_that) {
case _AdminMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fullName,  String email,  List<MemberRole> roles,  String? muid,  int? karma,  String? level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminMember() when $default != null:
return $default(_that.id,_that.fullName,_that.email,_that.roles,_that.muid,_that.karma,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fullName,  String email,  List<MemberRole> roles,  String? muid,  int? karma,  String? level)  $default,) {final _that = this;
switch (_that) {
case _AdminMember():
return $default(_that.id,_that.fullName,_that.email,_that.roles,_that.muid,_that.karma,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fullName,  String email,  List<MemberRole> roles,  String? muid,  int? karma,  String? level)?  $default,) {final _that = this;
switch (_that) {
case _AdminMember() when $default != null:
return $default(_that.id,_that.fullName,_that.email,_that.roles,_that.muid,_that.karma,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _AdminMember extends AdminMember {
  const _AdminMember({required this.id, required this.fullName, required this.email, required  List<MemberRole> roles, this.muid, this.karma, this.level}): _roles = roles,super._();
  

@override final  String id;
@override final  String fullName;
@override final  String email;
 final  List<MemberRole> _roles;
@override List<MemberRole> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override final  String? muid;
@override final  int? karma;
@override final  String? level;

/// Create a copy of AdminMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminMemberCopyWith<_AdminMember> get copyWith => __$AdminMemberCopyWithImpl<_AdminMember>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminMember&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,email,const DeepCollectionEquality().hash(_roles),muid,karma,level);
}

@override
String toString() {
    return 'AdminMember(id: $id, fullName: $fullName, email: $email, roles: $roles, muid: $muid, karma: $karma, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AdminMemberCopyWith<$Res> implements $AdminMemberCopyWith<$Res> {
  factory _$AdminMemberCopyWith(_AdminMember value, $Res Function(_AdminMember) _then) = __$AdminMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String email, List<MemberRole> roles, String? muid, int? karma, String? level
});




}
/// @nodoc
class __$AdminMemberCopyWithImpl<$Res>
    implements _$AdminMemberCopyWith<$Res> {
  __$AdminMemberCopyWithImpl(this._self, this._then);

  final _AdminMember _self;
  final $Res Function(_AdminMember) _then;

/// Create a copy of AdminMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? email = null,Object? roles = null,Object? muid = freezed,Object? karma = freezed,Object? level = freezed,}) {
  return _then(_AdminMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<MemberRole>,muid: freezed == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MemberOrganisation {

 String get id; String get title; String? get code;/// The backend's `org_type` ("College").
 String? get type;
/// Create a copy of MemberOrganisation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberOrganisationCopyWith<MemberOrganisation> get copyWith => _$MemberOrganisationCopyWithImpl<MemberOrganisation>(this as MemberOrganisation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MemberOrganisation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberOrganisation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.type, _this.type) || other.type == _this.type));
}


@override
int get hashCode {
  final _this = this as MemberOrganisation;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.type);
}

@override
String toString() {
  final _this = this as MemberOrganisation;
  return 'MemberOrganisation(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $MemberOrganisationCopyWith<$Res>  {
  factory $MemberOrganisationCopyWith(MemberOrganisation value, $Res Function(MemberOrganisation) _then) = _$MemberOrganisationCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? code, String? type
});




}
/// @nodoc
class _$MemberOrganisationCopyWithImpl<$Res>
    implements $MemberOrganisationCopyWith<$Res> {
  _$MemberOrganisationCopyWithImpl(this._self, this._then);

  final MemberOrganisation _self;
  final $Res Function(MemberOrganisation) _then;

/// Create a copy of MemberOrganisation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = freezed,Object? type = freezed,}) {
  return _then(MemberOrganisation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberOrganisation].
extension MemberOrganisationPatterns on MemberOrganisation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberOrganisation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberOrganisation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberOrganisation value)  $default,){
final _that = this;
switch (_that) {
case _MemberOrganisation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberOrganisation value)?  $default,){
final _that = this;
switch (_that) {
case _MemberOrganisation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? code,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberOrganisation() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? code,  String? type)  $default,) {final _that = this;
switch (_that) {
case _MemberOrganisation():
return $default(_that.id,_that.title,_that.code,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? code,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _MemberOrganisation() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.type);case _:
  return null;

}
}

}

/// @nodoc


class _MemberOrganisation implements MemberOrganisation {
  const _MemberOrganisation({required this.id, required this.title, this.code, this.type});
  

@override final  String id;
@override final  String title;
@override final  String? code;
/// The backend's `org_type` ("College").
@override final  String? type;

/// Create a copy of MemberOrganisation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberOrganisationCopyWith<_MemberOrganisation> get copyWith => __$MemberOrganisationCopyWithImpl<_MemberOrganisation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberOrganisation&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,type);
}

@override
String toString() {
    return 'MemberOrganisation(id: $id, title: $title, code: $code, type: $type)';
}


}

/// @nodoc
abstract mixin class _$MemberOrganisationCopyWith<$Res> implements $MemberOrganisationCopyWith<$Res> {
  factory _$MemberOrganisationCopyWith(_MemberOrganisation value, $Res Function(_MemberOrganisation) _then) = __$MemberOrganisationCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? code, String? type
});




}
/// @nodoc
class __$MemberOrganisationCopyWithImpl<$Res>
    implements _$MemberOrganisationCopyWith<$Res> {
  __$MemberOrganisationCopyWithImpl(this._self, this._then);

  final _MemberOrganisation _self;
  final $Res Function(_MemberOrganisation) _then;

/// Create a copy of MemberOrganisation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = freezed,Object? type = freezed,}) {
  return _then(_MemberOrganisation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MemberLinks {

 List<MemberOrganisation> get organisations; List<String> get interestGroups;
/// Create a copy of MemberLinks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberLinksCopyWith<MemberLinks> get copyWith => _$MemberLinksCopyWithImpl<MemberLinks>(this as MemberLinks, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MemberLinks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberLinks&&const DeepCollectionEquality().equals(other.organisations, _this.organisations)&&const DeepCollectionEquality().equals(other.interestGroups, _this.interestGroups));
}


@override
int get hashCode {
  final _this = this as MemberLinks;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.organisations),const DeepCollectionEquality().hash(_this.interestGroups));
}

@override
String toString() {
  final _this = this as MemberLinks;
  return 'MemberLinks(organisations: ${_this.organisations}, interestGroups: ${_this.interestGroups})';
}


}

/// @nodoc
abstract mixin class $MemberLinksCopyWith<$Res>  {
  factory $MemberLinksCopyWith(MemberLinks value, $Res Function(MemberLinks) _then) = _$MemberLinksCopyWithImpl;
@useResult
$Res call({
 List<MemberOrganisation> organisations, List<String> interestGroups
});




}
/// @nodoc
class _$MemberLinksCopyWithImpl<$Res>
    implements $MemberLinksCopyWith<$Res> {
  _$MemberLinksCopyWithImpl(this._self, this._then);

  final MemberLinks _self;
  final $Res Function(MemberLinks) _then;

/// Create a copy of MemberLinks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? organisations = null,Object? interestGroups = null,}) {
  return _then(MemberLinks(
organisations: null == organisations ? _self.organisations : organisations // ignore: cast_nullable_to_non_nullable
as List<MemberOrganisation>,interestGroups: null == interestGroups ? _self.interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberLinks].
extension MemberLinksPatterns on MemberLinks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberLinks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberLinks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberLinks value)  $default,){
final _that = this;
switch (_that) {
case _MemberLinks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberLinks value)?  $default,){
final _that = this;
switch (_that) {
case _MemberLinks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MemberOrganisation> organisations,  List<String> interestGroups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberLinks() when $default != null:
return $default(_that.organisations,_that.interestGroups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MemberOrganisation> organisations,  List<String> interestGroups)  $default,) {final _that = this;
switch (_that) {
case _MemberLinks():
return $default(_that.organisations,_that.interestGroups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MemberOrganisation> organisations,  List<String> interestGroups)?  $default,) {final _that = this;
switch (_that) {
case _MemberLinks() when $default != null:
return $default(_that.organisations,_that.interestGroups);case _:
  return null;

}
}

}

/// @nodoc


class _MemberLinks implements MemberLinks {
  const _MemberLinks({required  List<MemberOrganisation> organisations, required  List<String> interestGroups}): _organisations = organisations,_interestGroups = interestGroups;
  

 final  List<MemberOrganisation> _organisations;
@override List<MemberOrganisation> get organisations {
  if (_organisations is EqualUnmodifiableListView) return _organisations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_organisations);
}

 final  List<String> _interestGroups;
@override List<String> get interestGroups {
  if (_interestGroups is EqualUnmodifiableListView) return _interestGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interestGroups);
}


/// Create a copy of MemberLinks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberLinksCopyWith<_MemberLinks> get copyWith => __$MemberLinksCopyWithImpl<_MemberLinks>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberLinks&&const DeepCollectionEquality().equals(other.organisations, _organisations)&&const DeepCollectionEquality().equals(other.interestGroups, _interestGroups));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_organisations),const DeepCollectionEquality().hash(_interestGroups));
}

@override
String toString() {
    return 'MemberLinks(organisations: $organisations, interestGroups: $interestGroups)';
}


}

/// @nodoc
abstract mixin class _$MemberLinksCopyWith<$Res> implements $MemberLinksCopyWith<$Res> {
  factory _$MemberLinksCopyWith(_MemberLinks value, $Res Function(_MemberLinks) _then) = __$MemberLinksCopyWithImpl;
@override @useResult
$Res call({
 List<MemberOrganisation> organisations, List<String> interestGroups
});




}
/// @nodoc
class __$MemberLinksCopyWithImpl<$Res>
    implements _$MemberLinksCopyWith<$Res> {
  __$MemberLinksCopyWithImpl(this._self, this._then);

  final _MemberLinks _self;
  final $Res Function(_MemberLinks) _then;

/// Create a copy of MemberLinks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? organisations = null,Object? interestGroups = null,}) {
  return _then(_MemberLinks(
organisations: null == organisations ? _self._organisations : organisations // ignore: cast_nullable_to_non_nullable
as List<MemberOrganisation>,interestGroups: null == interestGroups ? _self._interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
