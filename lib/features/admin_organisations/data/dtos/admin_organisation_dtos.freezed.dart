// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_organisation_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminOrgRowDto {

 String get id; String get title; String get code; String? get affiliation; String? get district; String? get state; int? get userCount; int? get totalKarma;
/// Create a copy of AdminOrgRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrgRowDtoCopyWith<AdminOrgRowDto> get copyWith => _$AdminOrgRowDtoCopyWithImpl<AdminOrgRowDto>(this as AdminOrgRowDto, _$identity);

  /// Serializes this AdminOrgRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminOrgRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrgRowDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.affiliation, _this.affiliation) || other.affiliation == _this.affiliation)&&(identical(other.district, _this.district) || other.district == _this.district)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.userCount, _this.userCount) || other.userCount == _this.userCount)&&(identical(other.totalKarma, _this.totalKarma) || other.totalKarma == _this.totalKarma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminOrgRowDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.affiliation,_this.district,_this.state,_this.userCount,_this.totalKarma);
}

@override
String toString() {
  final _this = this as AdminOrgRowDto;
  return 'AdminOrgRowDto(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, affiliation: ${_this.affiliation}, district: ${_this.district}, state: ${_this.state}, userCount: ${_this.userCount}, totalKarma: ${_this.totalKarma})';
}


}

/// @nodoc
abstract mixin class $AdminOrgRowDtoCopyWith<$Res>  {
  factory $AdminOrgRowDtoCopyWith(AdminOrgRowDto value, $Res Function(AdminOrgRowDto) _then) = _$AdminOrgRowDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String code, String? affiliation, String? district, String? state, int? userCount, int? totalKarma
});




}
/// @nodoc
class _$AdminOrgRowDtoCopyWithImpl<$Res>
    implements $AdminOrgRowDtoCopyWith<$Res> {
  _$AdminOrgRowDtoCopyWithImpl(this._self, this._then);

  final AdminOrgRowDto _self;
  final $Res Function(AdminOrgRowDto) _then;

/// Create a copy of AdminOrgRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = null,Object? affiliation = freezed,Object? district = freezed,Object? state = freezed,Object? userCount = freezed,Object? totalKarma = freezed,}) {
  return _then(AdminOrgRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,affiliation: freezed == affiliation ? _self.affiliation : affiliation // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,userCount: freezed == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int?,totalKarma: freezed == totalKarma ? _self.totalKarma : totalKarma // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrgRowDto].
extension AdminOrgRowDtoPatterns on AdminOrgRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrgRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrgRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrgRowDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrgRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrgRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrgRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String code,  String? affiliation,  String? district,  String? state,  int? userCount,  int? totalKarma)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrgRowDto() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.affiliation,_that.district,_that.state,_that.userCount,_that.totalKarma);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String code,  String? affiliation,  String? district,  String? state,  int? userCount,  int? totalKarma)  $default,) {final _that = this;
switch (_that) {
case _AdminOrgRowDto():
return $default(_that.id,_that.title,_that.code,_that.affiliation,_that.district,_that.state,_that.userCount,_that.totalKarma);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String code,  String? affiliation,  String? district,  String? state,  int? userCount,  int? totalKarma)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrgRowDto() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.affiliation,_that.district,_that.state,_that.userCount,_that.totalKarma);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminOrgRowDto extends AdminOrgRowDto {
  const _AdminOrgRowDto({required this.id, this.title = '', this.code = '', this.affiliation, this.district, this.state, this.userCount, this.totalKarma}): super._();
  factory _AdminOrgRowDto.fromJson(Map<String, dynamic> json) => _$AdminOrgRowDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String code;
@override final  String? affiliation;
@override final  String? district;
@override final  String? state;
@override final  int? userCount;
@override final  int? totalKarma;

/// Create a copy of AdminOrgRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrgRowDtoCopyWith<_AdminOrgRowDto> get copyWith => __$AdminOrgRowDtoCopyWithImpl<_AdminOrgRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminOrgRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrgRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.affiliation, affiliation) || other.affiliation == affiliation)&&(identical(other.district, district) || other.district == district)&&(identical(other.state, state) || other.state == state)&&(identical(other.userCount, userCount) || other.userCount == userCount)&&(identical(other.totalKarma, totalKarma) || other.totalKarma == totalKarma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,affiliation,district,state,userCount,totalKarma);
}

@override
String toString() {
    return 'AdminOrgRowDto(id: $id, title: $title, code: $code, affiliation: $affiliation, district: $district, state: $state, userCount: $userCount, totalKarma: $totalKarma)';
}


}

/// @nodoc
abstract mixin class _$AdminOrgRowDtoCopyWith<$Res> implements $AdminOrgRowDtoCopyWith<$Res> {
  factory _$AdminOrgRowDtoCopyWith(_AdminOrgRowDto value, $Res Function(_AdminOrgRowDto) _then) = __$AdminOrgRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String code, String? affiliation, String? district, String? state, int? userCount, int? totalKarma
});




}
/// @nodoc
class __$AdminOrgRowDtoCopyWithImpl<$Res>
    implements _$AdminOrgRowDtoCopyWith<$Res> {
  __$AdminOrgRowDtoCopyWithImpl(this._self, this._then);

  final _AdminOrgRowDto _self;
  final $Res Function(_AdminOrgRowDto) _then;

/// Create a copy of AdminOrgRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = null,Object? affiliation = freezed,Object? district = freezed,Object? state = freezed,Object? userCount = freezed,Object? totalKarma = freezed,}) {
  return _then(_AdminOrgRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,affiliation: freezed == affiliation ? _self.affiliation : affiliation // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,userCount: freezed == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int?,totalKarma: freezed == totalKarma ? _self.totalKarma : totalKarma // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AdminOrganisationDto {

 String get id; String get title; String get code; String? get affiliationUuid; String? get affiliationName; String? get districtUuid; String? get districtName; String? get zoneName; String? get stateName; String? get countryName; int? get karma; int? get userCount;
/// Create a copy of AdminOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrganisationDtoCopyWith<AdminOrganisationDto> get copyWith => _$AdminOrganisationDtoCopyWithImpl<AdminOrganisationDto>(this as AdminOrganisationDto, _$identity);

  /// Serializes this AdminOrganisationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminOrganisationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrganisationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.affiliationUuid, _this.affiliationUuid) || other.affiliationUuid == _this.affiliationUuid)&&(identical(other.affiliationName, _this.affiliationName) || other.affiliationName == _this.affiliationName)&&(identical(other.districtUuid, _this.districtUuid) || other.districtUuid == _this.districtUuid)&&(identical(other.districtName, _this.districtName) || other.districtName == _this.districtName)&&(identical(other.zoneName, _this.zoneName) || other.zoneName == _this.zoneName)&&(identical(other.stateName, _this.stateName) || other.stateName == _this.stateName)&&(identical(other.countryName, _this.countryName) || other.countryName == _this.countryName)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.userCount, _this.userCount) || other.userCount == _this.userCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminOrganisationDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.affiliationUuid,_this.affiliationName,_this.districtUuid,_this.districtName,_this.zoneName,_this.stateName,_this.countryName,_this.karma,_this.userCount);
}

@override
String toString() {
  final _this = this as AdminOrganisationDto;
  return 'AdminOrganisationDto(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, affiliationUuid: ${_this.affiliationUuid}, affiliationName: ${_this.affiliationName}, districtUuid: ${_this.districtUuid}, districtName: ${_this.districtName}, zoneName: ${_this.zoneName}, stateName: ${_this.stateName}, countryName: ${_this.countryName}, karma: ${_this.karma}, userCount: ${_this.userCount})';
}


}

/// @nodoc
abstract mixin class $AdminOrganisationDtoCopyWith<$Res>  {
  factory $AdminOrganisationDtoCopyWith(AdminOrganisationDto value, $Res Function(AdminOrganisationDto) _then) = _$AdminOrganisationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String code, String? affiliationUuid, String? affiliationName, String? districtUuid, String? districtName, String? zoneName, String? stateName, String? countryName, int? karma, int? userCount
});




}
/// @nodoc
class _$AdminOrganisationDtoCopyWithImpl<$Res>
    implements $AdminOrganisationDtoCopyWith<$Res> {
  _$AdminOrganisationDtoCopyWithImpl(this._self, this._then);

  final AdminOrganisationDto _self;
  final $Res Function(AdminOrganisationDto) _then;

/// Create a copy of AdminOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = null,Object? affiliationUuid = freezed,Object? affiliationName = freezed,Object? districtUuid = freezed,Object? districtName = freezed,Object? zoneName = freezed,Object? stateName = freezed,Object? countryName = freezed,Object? karma = freezed,Object? userCount = freezed,}) {
  return _then(AdminOrganisationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,affiliationUuid: freezed == affiliationUuid ? _self.affiliationUuid : affiliationUuid // ignore: cast_nullable_to_non_nullable
as String?,affiliationName: freezed == affiliationName ? _self.affiliationName : affiliationName // ignore: cast_nullable_to_non_nullable
as String?,districtUuid: freezed == districtUuid ? _self.districtUuid : districtUuid // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,stateName: freezed == stateName ? _self.stateName : stateName // ignore: cast_nullable_to_non_nullable
as String?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,userCount: freezed == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrganisationDto].
extension AdminOrganisationDtoPatterns on AdminOrganisationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrganisationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrganisationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrganisationDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrganisationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrganisationDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrganisationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String code,  String? affiliationUuid,  String? affiliationName,  String? districtUuid,  String? districtName,  String? zoneName,  String? stateName,  String? countryName,  int? karma,  int? userCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrganisationDto() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.affiliationUuid,_that.affiliationName,_that.districtUuid,_that.districtName,_that.zoneName,_that.stateName,_that.countryName,_that.karma,_that.userCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String code,  String? affiliationUuid,  String? affiliationName,  String? districtUuid,  String? districtName,  String? zoneName,  String? stateName,  String? countryName,  int? karma,  int? userCount)  $default,) {final _that = this;
switch (_that) {
case _AdminOrganisationDto():
return $default(_that.id,_that.title,_that.code,_that.affiliationUuid,_that.affiliationName,_that.districtUuid,_that.districtName,_that.zoneName,_that.stateName,_that.countryName,_that.karma,_that.userCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String code,  String? affiliationUuid,  String? affiliationName,  String? districtUuid,  String? districtName,  String? zoneName,  String? stateName,  String? countryName,  int? karma,  int? userCount)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrganisationDto() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.affiliationUuid,_that.affiliationName,_that.districtUuid,_that.districtName,_that.zoneName,_that.stateName,_that.countryName,_that.karma,_that.userCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminOrganisationDto extends AdminOrganisationDto {
  const _AdminOrganisationDto({required this.id, this.title = '', this.code = '', this.affiliationUuid, this.affiliationName, this.districtUuid, this.districtName, this.zoneName, this.stateName, this.countryName, this.karma, this.userCount}): super._();
  factory _AdminOrganisationDto.fromJson(Map<String, dynamic> json) => _$AdminOrganisationDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String code;
@override final  String? affiliationUuid;
@override final  String? affiliationName;
@override final  String? districtUuid;
@override final  String? districtName;
@override final  String? zoneName;
@override final  String? stateName;
@override final  String? countryName;
@override final  int? karma;
@override final  int? userCount;

/// Create a copy of AdminOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrganisationDtoCopyWith<_AdminOrganisationDto> get copyWith => __$AdminOrganisationDtoCopyWithImpl<_AdminOrganisationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminOrganisationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrganisationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.affiliationUuid, affiliationUuid) || other.affiliationUuid == affiliationUuid)&&(identical(other.affiliationName, affiliationName) || other.affiliationName == affiliationName)&&(identical(other.districtUuid, districtUuid) || other.districtUuid == districtUuid)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.stateName, stateName) || other.stateName == stateName)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.userCount, userCount) || other.userCount == userCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,affiliationUuid,affiliationName,districtUuid,districtName,zoneName,stateName,countryName,karma,userCount);
}

@override
String toString() {
    return 'AdminOrganisationDto(id: $id, title: $title, code: $code, affiliationUuid: $affiliationUuid, affiliationName: $affiliationName, districtUuid: $districtUuid, districtName: $districtName, zoneName: $zoneName, stateName: $stateName, countryName: $countryName, karma: $karma, userCount: $userCount)';
}


}

/// @nodoc
abstract mixin class _$AdminOrganisationDtoCopyWith<$Res> implements $AdminOrganisationDtoCopyWith<$Res> {
  factory _$AdminOrganisationDtoCopyWith(_AdminOrganisationDto value, $Res Function(_AdminOrganisationDto) _then) = __$AdminOrganisationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String code, String? affiliationUuid, String? affiliationName, String? districtUuid, String? districtName, String? zoneName, String? stateName, String? countryName, int? karma, int? userCount
});




}
/// @nodoc
class __$AdminOrganisationDtoCopyWithImpl<$Res>
    implements _$AdminOrganisationDtoCopyWith<$Res> {
  __$AdminOrganisationDtoCopyWithImpl(this._self, this._then);

  final _AdminOrganisationDto _self;
  final $Res Function(_AdminOrganisationDto) _then;

/// Create a copy of AdminOrganisationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = null,Object? affiliationUuid = freezed,Object? affiliationName = freezed,Object? districtUuid = freezed,Object? districtName = freezed,Object? zoneName = freezed,Object? stateName = freezed,Object? countryName = freezed,Object? karma = freezed,Object? userCount = freezed,}) {
  return _then(_AdminOrganisationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,affiliationUuid: freezed == affiliationUuid ? _self.affiliationUuid : affiliationUuid // ignore: cast_nullable_to_non_nullable
as String?,affiliationName: freezed == affiliationName ? _self.affiliationName : affiliationName // ignore: cast_nullable_to_non_nullable
as String?,districtUuid: freezed == districtUuid ? _self.districtUuid : districtUuid // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,stateName: freezed == stateName ? _self.stateName : stateName // ignore: cast_nullable_to_non_nullable
as String?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,userCount: freezed == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AffiliationDto {

 String get id; String get title;
/// Create a copy of AffiliationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AffiliationDtoCopyWith<AffiliationDto> get copyWith => _$AffiliationDtoCopyWithImpl<AffiliationDto>(this as AffiliationDto, _$identity);

  /// Serializes this AffiliationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AffiliationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AffiliationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AffiliationDto;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as AffiliationDto;
  return 'AffiliationDto(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $AffiliationDtoCopyWith<$Res>  {
  factory $AffiliationDtoCopyWith(AffiliationDto value, $Res Function(AffiliationDto) _then) = _$AffiliationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class _$AffiliationDtoCopyWithImpl<$Res>
    implements $AffiliationDtoCopyWith<$Res> {
  _$AffiliationDtoCopyWithImpl(this._self, this._then);

  final AffiliationDto _self;
  final $Res Function(AffiliationDto) _then;

/// Create a copy of AffiliationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(AffiliationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AffiliationDto].
extension AffiliationDtoPatterns on AffiliationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AffiliationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AffiliationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AffiliationDto value)  $default,){
final _that = this;
switch (_that) {
case _AffiliationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AffiliationDto value)?  $default,){
final _that = this;
switch (_that) {
case _AffiliationDto() when $default != null:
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
case _AffiliationDto() when $default != null:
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
case _AffiliationDto():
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
case _AffiliationDto() when $default != null:
return $default(_that.id,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AffiliationDto extends AffiliationDto {
  const _AffiliationDto({required this.id, this.title = ''}): super._();
  factory _AffiliationDto.fromJson(Map<String, dynamic> json) => _$AffiliationDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String title;

/// Create a copy of AffiliationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AffiliationDtoCopyWith<_AffiliationDto> get copyWith => __$AffiliationDtoCopyWithImpl<_AffiliationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AffiliationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AffiliationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'AffiliationDto(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$AffiliationDtoCopyWith<$Res> implements $AffiliationDtoCopyWith<$Res> {
  factory _$AffiliationDtoCopyWith(_AffiliationDto value, $Res Function(_AffiliationDto) _then) = __$AffiliationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class __$AffiliationDtoCopyWithImpl<$Res>
    implements _$AffiliationDtoCopyWith<$Res> {
  __$AffiliationDtoCopyWithImpl(this._self, this._then);

  final _AffiliationDto _self;
  final $Res Function(_AffiliationDto) _then;

/// Create a copy of AffiliationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_AffiliationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LocationDto {

 String get id; String get location;
/// Create a copy of LocationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationDtoCopyWith<LocationDto> get copyWith => _$LocationDtoCopyWithImpl<LocationDto>(this as LocationDto, _$identity);

  /// Serializes this LocationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.location, _this.location) || other.location == _this.location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationDto;
  return Object.hash(runtimeType,_this.id,_this.location);
}

@override
String toString() {
  final _this = this as LocationDto;
  return 'LocationDto(id: ${_this.id}, location: ${_this.location})';
}


}

/// @nodoc
abstract mixin class $LocationDtoCopyWith<$Res>  {
  factory $LocationDtoCopyWith(LocationDto value, $Res Function(LocationDto) _then) = _$LocationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String location
});




}
/// @nodoc
class _$LocationDtoCopyWithImpl<$Res>
    implements $LocationDtoCopyWith<$Res> {
  _$LocationDtoCopyWithImpl(this._self, this._then);

  final LocationDto _self;
  final $Res Function(LocationDto) _then;

/// Create a copy of LocationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? location = null,}) {
  return _then(LocationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationDto].
extension LocationDtoPatterns on LocationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationDto value)  $default,){
final _that = this;
switch (_that) {
case _LocationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationDto value)?  $default,){
final _that = this;
switch (_that) {
case _LocationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationDto() when $default != null:
return $default(_that.id,_that.location);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String location)  $default,) {final _that = this;
switch (_that) {
case _LocationDto():
return $default(_that.id,_that.location);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String location)?  $default,) {final _that = this;
switch (_that) {
case _LocationDto() when $default != null:
return $default(_that.id,_that.location);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationDto extends LocationDto {
  const _LocationDto({required this.id, this.location = ''}): super._();
  factory _LocationDto.fromJson(Map<String, dynamic> json) => _$LocationDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String location;

/// Create a copy of LocationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationDtoCopyWith<_LocationDto> get copyWith => __$LocationDtoCopyWithImpl<_LocationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.location, location) || other.location == location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,location);
}

@override
String toString() {
    return 'LocationDto(id: $id, location: $location)';
}


}

/// @nodoc
abstract mixin class _$LocationDtoCopyWith<$Res> implements $LocationDtoCopyWith<$Res> {
  factory _$LocationDtoCopyWith(_LocationDto value, $Res Function(_LocationDto) _then) = __$LocationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String location
});




}
/// @nodoc
class __$LocationDtoCopyWithImpl<$Res>
    implements _$LocationDtoCopyWith<$Res> {
  __$LocationDtoCopyWithImpl(this._self, this._then);

  final _LocationDto _self;
  final $Res Function(_LocationDto) _then;

/// Create a copy of LocationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? location = null,}) {
  return _then(_LocationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
