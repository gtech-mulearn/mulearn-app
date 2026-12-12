// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_organisation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrgRow {

 String get id; String get title; String get code; AdminOrgType get type; int get members; int get karma; String? get affiliation; String? get district; String? get state;
/// Create a copy of AdminOrgRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrgRowCopyWith<AdminOrgRow> get copyWith => _$AdminOrgRowCopyWithImpl<AdminOrgRow>(this as AdminOrgRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrgRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrgRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.members, _this.members) || other.members == _this.members)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.affiliation, _this.affiliation) || other.affiliation == _this.affiliation)&&(identical(other.district, _this.district) || other.district == _this.district)&&(identical(other.state, _this.state) || other.state == _this.state));
}


@override
int get hashCode {
  final _this = this as AdminOrgRow;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.type,_this.members,_this.karma,_this.affiliation,_this.district,_this.state);
}

@override
String toString() {
  final _this = this as AdminOrgRow;
  return 'AdminOrgRow(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, type: ${_this.type}, members: ${_this.members}, karma: ${_this.karma}, affiliation: ${_this.affiliation}, district: ${_this.district}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $AdminOrgRowCopyWith<$Res>  {
  factory $AdminOrgRowCopyWith(AdminOrgRow value, $Res Function(AdminOrgRow) _then) = _$AdminOrgRowCopyWithImpl;
@useResult
$Res call({
 String id, String title, String code, AdminOrgType type, int members, int karma, String? affiliation, String? district, String? state
});




}
/// @nodoc
class _$AdminOrgRowCopyWithImpl<$Res>
    implements $AdminOrgRowCopyWith<$Res> {
  _$AdminOrgRowCopyWithImpl(this._self, this._then);

  final AdminOrgRow _self;
  final $Res Function(AdminOrgRow) _then;

/// Create a copy of AdminOrgRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = null,Object? type = null,Object? members = null,Object? karma = null,Object? affiliation = freezed,Object? district = freezed,Object? state = freezed,}) {
  return _then(AdminOrgRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AdminOrgType,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,affiliation: freezed == affiliation ? _self.affiliation : affiliation // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrgRow].
extension AdminOrgRowPatterns on AdminOrgRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrgRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrgRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrgRow value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrgRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrgRow value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrgRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String code,  AdminOrgType type,  int members,  int karma,  String? affiliation,  String? district,  String? state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrgRow() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.type,_that.members,_that.karma,_that.affiliation,_that.district,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String code,  AdminOrgType type,  int members,  int karma,  String? affiliation,  String? district,  String? state)  $default,) {final _that = this;
switch (_that) {
case _AdminOrgRow():
return $default(_that.id,_that.title,_that.code,_that.type,_that.members,_that.karma,_that.affiliation,_that.district,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String code,  AdminOrgType type,  int members,  int karma,  String? affiliation,  String? district,  String? state)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrgRow() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.type,_that.members,_that.karma,_that.affiliation,_that.district,_that.state);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrgRow extends AdminOrgRow {
  const _AdminOrgRow({required this.id, required this.title, required this.code, required this.type, required this.members, required this.karma, this.affiliation, this.district, this.state}): super._();
  

@override final  String id;
@override final  String title;
@override final  String code;
@override final  AdminOrgType type;
@override final  int members;
@override final  int karma;
@override final  String? affiliation;
@override final  String? district;
@override final  String? state;

/// Create a copy of AdminOrgRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrgRowCopyWith<_AdminOrgRow> get copyWith => __$AdminOrgRowCopyWithImpl<_AdminOrgRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrgRow&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.type, type) || other.type == type)&&(identical(other.members, members) || other.members == members)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.affiliation, affiliation) || other.affiliation == affiliation)&&(identical(other.district, district) || other.district == district)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,type,members,karma,affiliation,district,state);
}

@override
String toString() {
    return 'AdminOrgRow(id: $id, title: $title, code: $code, type: $type, members: $members, karma: $karma, affiliation: $affiliation, district: $district, state: $state)';
}


}

/// @nodoc
abstract mixin class _$AdminOrgRowCopyWith<$Res> implements $AdminOrgRowCopyWith<$Res> {
  factory _$AdminOrgRowCopyWith(_AdminOrgRow value, $Res Function(_AdminOrgRow) _then) = __$AdminOrgRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String code, AdminOrgType type, int members, int karma, String? affiliation, String? district, String? state
});




}
/// @nodoc
class __$AdminOrgRowCopyWithImpl<$Res>
    implements _$AdminOrgRowCopyWith<$Res> {
  __$AdminOrgRowCopyWithImpl(this._self, this._then);

  final _AdminOrgRow _self;
  final $Res Function(_AdminOrgRow) _then;

/// Create a copy of AdminOrgRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = null,Object? type = null,Object? members = null,Object? karma = null,Object? affiliation = freezed,Object? district = freezed,Object? state = freezed,}) {
  return _then(_AdminOrgRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AdminOrgType,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,affiliation: freezed == affiliation ? _self.affiliation : affiliation // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AdminOrganisation {

 String get id; String get title; String get code; int get members; int get karma; String? get affiliationId; String? get affiliationName; String? get districtId; String? get districtName; String? get zoneName; String? get stateName; String? get countryName;
/// Create a copy of AdminOrganisation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrganisationCopyWith<AdminOrganisation> get copyWith => _$AdminOrganisationCopyWithImpl<AdminOrganisation>(this as AdminOrganisation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrganisation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrganisation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.members, _this.members) || other.members == _this.members)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.affiliationId, _this.affiliationId) || other.affiliationId == _this.affiliationId)&&(identical(other.affiliationName, _this.affiliationName) || other.affiliationName == _this.affiliationName)&&(identical(other.districtId, _this.districtId) || other.districtId == _this.districtId)&&(identical(other.districtName, _this.districtName) || other.districtName == _this.districtName)&&(identical(other.zoneName, _this.zoneName) || other.zoneName == _this.zoneName)&&(identical(other.stateName, _this.stateName) || other.stateName == _this.stateName)&&(identical(other.countryName, _this.countryName) || other.countryName == _this.countryName));
}


@override
int get hashCode {
  final _this = this as AdminOrganisation;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.members,_this.karma,_this.affiliationId,_this.affiliationName,_this.districtId,_this.districtName,_this.zoneName,_this.stateName,_this.countryName);
}

@override
String toString() {
  final _this = this as AdminOrganisation;
  return 'AdminOrganisation(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, members: ${_this.members}, karma: ${_this.karma}, affiliationId: ${_this.affiliationId}, affiliationName: ${_this.affiliationName}, districtId: ${_this.districtId}, districtName: ${_this.districtName}, zoneName: ${_this.zoneName}, stateName: ${_this.stateName}, countryName: ${_this.countryName})';
}


}

/// @nodoc
abstract mixin class $AdminOrganisationCopyWith<$Res>  {
  factory $AdminOrganisationCopyWith(AdminOrganisation value, $Res Function(AdminOrganisation) _then) = _$AdminOrganisationCopyWithImpl;
@useResult
$Res call({
 String id, String title, String code, int members, int karma, String? affiliationId, String? affiliationName, String? districtId, String? districtName, String? zoneName, String? stateName, String? countryName
});




}
/// @nodoc
class _$AdminOrganisationCopyWithImpl<$Res>
    implements $AdminOrganisationCopyWith<$Res> {
  _$AdminOrganisationCopyWithImpl(this._self, this._then);

  final AdminOrganisation _self;
  final $Res Function(AdminOrganisation) _then;

/// Create a copy of AdminOrganisation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = null,Object? members = null,Object? karma = null,Object? affiliationId = freezed,Object? affiliationName = freezed,Object? districtId = freezed,Object? districtName = freezed,Object? zoneName = freezed,Object? stateName = freezed,Object? countryName = freezed,}) {
  return _then(AdminOrganisation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,affiliationId: freezed == affiliationId ? _self.affiliationId : affiliationId // ignore: cast_nullable_to_non_nullable
as String?,affiliationName: freezed == affiliationName ? _self.affiliationName : affiliationName // ignore: cast_nullable_to_non_nullable
as String?,districtId: freezed == districtId ? _self.districtId : districtId // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,stateName: freezed == stateName ? _self.stateName : stateName // ignore: cast_nullable_to_non_nullable
as String?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrganisation].
extension AdminOrganisationPatterns on AdminOrganisation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrganisation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrganisation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrganisation value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrganisation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrganisation value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrganisation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String code,  int members,  int karma,  String? affiliationId,  String? affiliationName,  String? districtId,  String? districtName,  String? zoneName,  String? stateName,  String? countryName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrganisation() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.members,_that.karma,_that.affiliationId,_that.affiliationName,_that.districtId,_that.districtName,_that.zoneName,_that.stateName,_that.countryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String code,  int members,  int karma,  String? affiliationId,  String? affiliationName,  String? districtId,  String? districtName,  String? zoneName,  String? stateName,  String? countryName)  $default,) {final _that = this;
switch (_that) {
case _AdminOrganisation():
return $default(_that.id,_that.title,_that.code,_that.members,_that.karma,_that.affiliationId,_that.affiliationName,_that.districtId,_that.districtName,_that.zoneName,_that.stateName,_that.countryName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String code,  int members,  int karma,  String? affiliationId,  String? affiliationName,  String? districtId,  String? districtName,  String? zoneName,  String? stateName,  String? countryName)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrganisation() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.members,_that.karma,_that.affiliationId,_that.affiliationName,_that.districtId,_that.districtName,_that.zoneName,_that.stateName,_that.countryName);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrganisation extends AdminOrganisation {
  const _AdminOrganisation({required this.id, required this.title, required this.code, required this.members, required this.karma, this.affiliationId, this.affiliationName, this.districtId, this.districtName, this.zoneName, this.stateName, this.countryName}): super._();
  

@override final  String id;
@override final  String title;
@override final  String code;
@override final  int members;
@override final  int karma;
@override final  String? affiliationId;
@override final  String? affiliationName;
@override final  String? districtId;
@override final  String? districtName;
@override final  String? zoneName;
@override final  String? stateName;
@override final  String? countryName;

/// Create a copy of AdminOrganisation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrganisationCopyWith<_AdminOrganisation> get copyWith => __$AdminOrganisationCopyWithImpl<_AdminOrganisation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrganisation&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.members, members) || other.members == members)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.affiliationId, affiliationId) || other.affiliationId == affiliationId)&&(identical(other.affiliationName, affiliationName) || other.affiliationName == affiliationName)&&(identical(other.districtId, districtId) || other.districtId == districtId)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.stateName, stateName) || other.stateName == stateName)&&(identical(other.countryName, countryName) || other.countryName == countryName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,members,karma,affiliationId,affiliationName,districtId,districtName,zoneName,stateName,countryName);
}

@override
String toString() {
    return 'AdminOrganisation(id: $id, title: $title, code: $code, members: $members, karma: $karma, affiliationId: $affiliationId, affiliationName: $affiliationName, districtId: $districtId, districtName: $districtName, zoneName: $zoneName, stateName: $stateName, countryName: $countryName)';
}


}

/// @nodoc
abstract mixin class _$AdminOrganisationCopyWith<$Res> implements $AdminOrganisationCopyWith<$Res> {
  factory _$AdminOrganisationCopyWith(_AdminOrganisation value, $Res Function(_AdminOrganisation) _then) = __$AdminOrganisationCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String code, int members, int karma, String? affiliationId, String? affiliationName, String? districtId, String? districtName, String? zoneName, String? stateName, String? countryName
});




}
/// @nodoc
class __$AdminOrganisationCopyWithImpl<$Res>
    implements _$AdminOrganisationCopyWith<$Res> {
  __$AdminOrganisationCopyWithImpl(this._self, this._then);

  final _AdminOrganisation _self;
  final $Res Function(_AdminOrganisation) _then;

/// Create a copy of AdminOrganisation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = null,Object? members = null,Object? karma = null,Object? affiliationId = freezed,Object? affiliationName = freezed,Object? districtId = freezed,Object? districtName = freezed,Object? zoneName = freezed,Object? stateName = freezed,Object? countryName = freezed,}) {
  return _then(_AdminOrganisation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,affiliationId: freezed == affiliationId ? _self.affiliationId : affiliationId // ignore: cast_nullable_to_non_nullable
as String?,affiliationName: freezed == affiliationName ? _self.affiliationName : affiliationName // ignore: cast_nullable_to_non_nullable
as String?,districtId: freezed == districtId ? _self.districtId : districtId // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,stateName: freezed == stateName ? _self.stateName : stateName // ignore: cast_nullable_to_non_nullable
as String?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
