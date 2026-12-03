// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'current_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CurrentUser {

 String get muid; String get fullName; List<String> get roles; bool get existInGuild; String? get profilePic; String? get company;/// Pathways picked in onboarding (`coder`, `maker`, …). Empty means the
/// interests step was never finished.
 List<String> get userDomains;/// Dynamic capabilities granted to the user (e.g. `Push Notifications`).
 List<String> get dynamicType;
/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrentUserCopyWith<CurrentUser> get copyWith => _$CurrentUserCopyWithImpl<CurrentUser>(this as CurrentUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CurrentUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrentUser&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.existInGuild, _this.existInGuild) || other.existInGuild == _this.existInGuild)&&(identical(other.profilePic, _this.profilePic) || other.profilePic == _this.profilePic)&&(identical(other.company, _this.company) || other.company == _this.company)&&const DeepCollectionEquality().equals(other.userDomains, _this.userDomains)&&const DeepCollectionEquality().equals(other.dynamicType, _this.dynamicType));
}


@override
int get hashCode {
  final _this = this as CurrentUser;
  return Object.hash(runtimeType,_this.muid,_this.fullName,const DeepCollectionEquality().hash(_this.roles),_this.existInGuild,_this.profilePic,_this.company,const DeepCollectionEquality().hash(_this.userDomains),const DeepCollectionEquality().hash(_this.dynamicType));
}

@override
String toString() {
  final _this = this as CurrentUser;
  return 'CurrentUser(muid: ${_this.muid}, fullName: ${_this.fullName}, roles: ${_this.roles}, existInGuild: ${_this.existInGuild}, profilePic: ${_this.profilePic}, company: ${_this.company}, userDomains: ${_this.userDomains}, dynamicType: ${_this.dynamicType})';
}


}

/// @nodoc
abstract mixin class $CurrentUserCopyWith<$Res>  {
  factory $CurrentUserCopyWith(CurrentUser value, $Res Function(CurrentUser) _then) = _$CurrentUserCopyWithImpl;
@useResult
$Res call({
 String muid, String fullName, List<String> roles, bool existInGuild, String? profilePic, String? company, List<String> userDomains, List<String> dynamicType
});




}
/// @nodoc
class _$CurrentUserCopyWithImpl<$Res>
    implements $CurrentUserCopyWith<$Res> {
  _$CurrentUserCopyWithImpl(this._self, this._then);

  final CurrentUser _self;
  final $Res Function(CurrentUser) _then;

/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? muid = null,Object? fullName = null,Object? roles = null,Object? existInGuild = null,Object? profilePic = freezed,Object? company = freezed,Object? userDomains = null,Object? dynamicType = null,}) {
  return _then(CurrentUser(
muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,existInGuild: null == existInGuild ? _self.existInGuild : existInGuild // ignore: cast_nullable_to_non_nullable
as bool,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,userDomains: null == userDomains ? _self.userDomains : userDomains // ignore: cast_nullable_to_non_nullable
as List<String>,dynamicType: null == dynamicType ? _self.dynamicType : dynamicType // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrentUser].
extension CurrentUserPatterns on CurrentUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrentUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrentUser value)  $default,){
final _that = this;
switch (_that) {
case _CurrentUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrentUser value)?  $default,){
final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String muid,  String fullName,  List<String> roles,  bool existInGuild,  String? profilePic,  String? company,  List<String> userDomains,  List<String> dynamicType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
return $default(_that.muid,_that.fullName,_that.roles,_that.existInGuild,_that.profilePic,_that.company,_that.userDomains,_that.dynamicType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String muid,  String fullName,  List<String> roles,  bool existInGuild,  String? profilePic,  String? company,  List<String> userDomains,  List<String> dynamicType)  $default,) {final _that = this;
switch (_that) {
case _CurrentUser():
return $default(_that.muid,_that.fullName,_that.roles,_that.existInGuild,_that.profilePic,_that.company,_that.userDomains,_that.dynamicType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String muid,  String fullName,  List<String> roles,  bool existInGuild,  String? profilePic,  String? company,  List<String> userDomains,  List<String> dynamicType)?  $default,) {final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
return $default(_that.muid,_that.fullName,_that.roles,_that.existInGuild,_that.profilePic,_that.company,_that.userDomains,_that.dynamicType);case _:
  return null;

}
}

}

/// @nodoc


class _CurrentUser extends CurrentUser {
  const _CurrentUser({required this.muid, required this.fullName,  List<String> roles = const [], this.existInGuild = false, this.profilePic, this.company,  List<String> userDomains = const [],  List<String> dynamicType = const []}): _roles = roles,_userDomains = userDomains,_dynamicType = dynamicType,super._();
  

@override final  String muid;
@override final  String fullName;
 final  List<String> _roles;
@override@JsonKey() List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override@JsonKey() final  bool existInGuild;
@override final  String? profilePic;
@override final  String? company;
/// Pathways picked in onboarding (`coder`, `maker`, …). Empty means the
/// interests step was never finished.
 final  List<String> _userDomains;
/// Pathways picked in onboarding (`coder`, `maker`, …). Empty means the
/// interests step was never finished.
@override@JsonKey() List<String> get userDomains {
  if (_userDomains is EqualUnmodifiableListView) return _userDomains;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_userDomains);
}

/// Dynamic capabilities granted to the user (e.g. `Push Notifications`).
 final  List<String> _dynamicType;
/// Dynamic capabilities granted to the user (e.g. `Push Notifications`).
@override@JsonKey() List<String> get dynamicType {
  if (_dynamicType is EqualUnmodifiableListView) return _dynamicType;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dynamicType);
}


/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrentUserCopyWith<_CurrentUser> get copyWith => __$CurrentUserCopyWithImpl<_CurrentUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrentUser&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.existInGuild, existInGuild) || other.existInGuild == existInGuild)&&(identical(other.profilePic, profilePic) || other.profilePic == profilePic)&&(identical(other.company, company) || other.company == company)&&const DeepCollectionEquality().equals(other.userDomains, _userDomains)&&const DeepCollectionEquality().equals(other.dynamicType, _dynamicType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,muid,fullName,const DeepCollectionEquality().hash(_roles),existInGuild,profilePic,company,const DeepCollectionEquality().hash(_userDomains),const DeepCollectionEquality().hash(_dynamicType));
}

@override
String toString() {
    return 'CurrentUser(muid: $muid, fullName: $fullName, roles: $roles, existInGuild: $existInGuild, profilePic: $profilePic, company: $company, userDomains: $userDomains, dynamicType: $dynamicType)';
}


}

/// @nodoc
abstract mixin class _$CurrentUserCopyWith<$Res> implements $CurrentUserCopyWith<$Res> {
  factory _$CurrentUserCopyWith(_CurrentUser value, $Res Function(_CurrentUser) _then) = __$CurrentUserCopyWithImpl;
@override @useResult
$Res call({
 String muid, String fullName, List<String> roles, bool existInGuild, String? profilePic, String? company, List<String> userDomains, List<String> dynamicType
});




}
/// @nodoc
class __$CurrentUserCopyWithImpl<$Res>
    implements _$CurrentUserCopyWith<$Res> {
  __$CurrentUserCopyWithImpl(this._self, this._then);

  final _CurrentUser _self;
  final $Res Function(_CurrentUser) _then;

/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? muid = null,Object? fullName = null,Object? roles = null,Object? existInGuild = null,Object? profilePic = freezed,Object? company = freezed,Object? userDomains = null,Object? dynamicType = null,}) {
  return _then(_CurrentUser(
muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,existInGuild: null == existInGuild ? _self.existInGuild : existInGuild // ignore: cast_nullable_to_non_nullable
as bool,profilePic: freezed == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,userDomains: null == userDomains ? _self._userDomains : userDomains // ignore: cast_nullable_to_non_nullable
as List<String>,dynamicType: null == dynamicType ? _self._dynamicType : dynamicType // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
