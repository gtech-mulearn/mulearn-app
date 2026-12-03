// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_admin_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushAudienceDto {

 String get type; List<String> get ids;
/// Create a copy of PushAudienceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushAudienceDtoCopyWith<PushAudienceDto> get copyWith => _$PushAudienceDtoCopyWithImpl<PushAudienceDto>(this as PushAudienceDto, _$identity);

  /// Serializes this PushAudienceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushAudienceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushAudienceDto&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushAudienceDto;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as PushAudienceDto;
  return 'PushAudienceDto(type: ${_this.type}, ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $PushAudienceDtoCopyWith<$Res>  {
  factory $PushAudienceDtoCopyWith(PushAudienceDto value, $Res Function(PushAudienceDto) _then) = _$PushAudienceDtoCopyWithImpl;
@useResult
$Res call({
 String type, List<String> ids
});




}
/// @nodoc
class _$PushAudienceDtoCopyWithImpl<$Res>
    implements $PushAudienceDtoCopyWith<$Res> {
  _$PushAudienceDtoCopyWithImpl(this._self, this._then);

  final PushAudienceDto _self;
  final $Res Function(PushAudienceDto) _then;

/// Create a copy of PushAudienceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? ids = null,}) {
  return _then(PushAudienceDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushAudienceDto].
extension PushAudienceDtoPatterns on PushAudienceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushAudienceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushAudienceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushAudienceDto value)  $default,){
final _that = this;
switch (_that) {
case _PushAudienceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushAudienceDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushAudienceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  List<String> ids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushAudienceDto() when $default != null:
return $default(_that.type,_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  List<String> ids)  $default,) {final _that = this;
switch (_that) {
case _PushAudienceDto():
return $default(_that.type,_that.ids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  List<String> ids)?  $default,) {final _that = this;
switch (_that) {
case _PushAudienceDto() when $default != null:
return $default(_that.type,_that.ids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushAudienceDto extends PushAudienceDto {
  const _PushAudienceDto({required this.type,  List<String> ids = const <String>[]}): _ids = ids,super._();
  factory _PushAudienceDto.fromJson(Map<String, dynamic> json) => _$PushAudienceDtoFromJson(json);

@override final  String type;
 final  List<String> _ids;
@override@JsonKey() List<String> get ids {
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ids);
}


/// Create a copy of PushAudienceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushAudienceDtoCopyWith<_PushAudienceDto> get copyWith => __$PushAudienceDtoCopyWithImpl<_PushAudienceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushAudienceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushAudienceDto&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.ids, _ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'PushAudienceDto(type: $type, ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$PushAudienceDtoCopyWith<$Res> implements $PushAudienceDtoCopyWith<$Res> {
  factory _$PushAudienceDtoCopyWith(_PushAudienceDto value, $Res Function(_PushAudienceDto) _then) = __$PushAudienceDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, List<String> ids
});




}
/// @nodoc
class __$PushAudienceDtoCopyWithImpl<$Res>
    implements _$PushAudienceDtoCopyWith<$Res> {
  __$PushAudienceDtoCopyWithImpl(this._self, this._then);

  final _PushAudienceDto _self;
  final $Res Function(_PushAudienceDto) _then;

/// Create a copy of PushAudienceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? ids = null,}) {
  return _then(_PushAudienceDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PushCampaignDto {

 String get id; String get title; String get body; PushAudienceDto get audience; String get status; bool get respectQuietHours; String get createdAt; int get targetCount; int get sentCount; int get skippedCount; int get failedCount; String? get route; String? get scheduledAt; String? get sentAt; String? get createdBy;
/// Create a copy of PushCampaignDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushCampaignDtoCopyWith<PushCampaignDto> get copyWith => _$PushCampaignDtoCopyWithImpl<PushCampaignDto>(this as PushCampaignDto, _$identity);

  /// Serializes this PushCampaignDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushCampaignDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushCampaignDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.respectQuietHours, _this.respectQuietHours) || other.respectQuietHours == _this.respectQuietHours)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.targetCount, _this.targetCount) || other.targetCount == _this.targetCount)&&(identical(other.sentCount, _this.sentCount) || other.sentCount == _this.sentCount)&&(identical(other.skippedCount, _this.skippedCount) || other.skippedCount == _this.skippedCount)&&(identical(other.failedCount, _this.failedCount) || other.failedCount == _this.failedCount)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushCampaignDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.audience,_this.status,_this.respectQuietHours,_this.createdAt,_this.targetCount,_this.sentCount,_this.skippedCount,_this.failedCount,_this.route,_this.scheduledAt,_this.sentAt,_this.createdBy);
}

@override
String toString() {
  final _this = this as PushCampaignDto;
  return 'PushCampaignDto(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, audience: ${_this.audience}, status: ${_this.status}, respectQuietHours: ${_this.respectQuietHours}, createdAt: ${_this.createdAt}, targetCount: ${_this.targetCount}, sentCount: ${_this.sentCount}, skippedCount: ${_this.skippedCount}, failedCount: ${_this.failedCount}, route: ${_this.route}, scheduledAt: ${_this.scheduledAt}, sentAt: ${_this.sentAt}, createdBy: ${_this.createdBy})';
}


}

/// @nodoc
abstract mixin class $PushCampaignDtoCopyWith<$Res>  {
  factory $PushCampaignDtoCopyWith(PushCampaignDto value, $Res Function(PushCampaignDto) _then) = _$PushCampaignDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, PushAudienceDto audience, String status, bool respectQuietHours, String createdAt, int targetCount, int sentCount, int skippedCount, int failedCount, String? route, String? scheduledAt, String? sentAt, String? createdBy
});


$PushAudienceDtoCopyWith<$Res> get audience;

}
/// @nodoc
class _$PushCampaignDtoCopyWithImpl<$Res>
    implements $PushCampaignDtoCopyWith<$Res> {
  _$PushCampaignDtoCopyWithImpl(this._self, this._then);

  final PushCampaignDto _self;
  final $Res Function(PushCampaignDto) _then;

/// Create a copy of PushCampaignDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? audience = null,Object? status = null,Object? respectQuietHours = null,Object? createdAt = null,Object? targetCount = null,Object? sentCount = null,Object? skippedCount = null,Object? failedCount = null,Object? route = freezed,Object? scheduledAt = freezed,Object? sentAt = freezed,Object? createdBy = freezed,}) {
  return _then(PushCampaignDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as PushAudienceDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,respectQuietHours: null == respectQuietHours ? _self.respectQuietHours : respectQuietHours // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PushCampaignDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushAudienceDtoCopyWith<$Res> get audience {
  
  return $PushAudienceDtoCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// Adds pattern-matching-related methods to [PushCampaignDto].
extension PushCampaignDtoPatterns on PushCampaignDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushCampaignDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushCampaignDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushCampaignDto value)  $default,){
final _that = this;
switch (_that) {
case _PushCampaignDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushCampaignDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushCampaignDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body,  PushAudienceDto audience,  String status,  bool respectQuietHours,  String createdAt,  int targetCount,  int sentCount,  int skippedCount,  int failedCount,  String? route,  String? scheduledAt,  String? sentAt,  String? createdBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushCampaignDto() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.audience,_that.status,_that.respectQuietHours,_that.createdAt,_that.targetCount,_that.sentCount,_that.skippedCount,_that.failedCount,_that.route,_that.scheduledAt,_that.sentAt,_that.createdBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body,  PushAudienceDto audience,  String status,  bool respectQuietHours,  String createdAt,  int targetCount,  int sentCount,  int skippedCount,  int failedCount,  String? route,  String? scheduledAt,  String? sentAt,  String? createdBy)  $default,) {final _that = this;
switch (_that) {
case _PushCampaignDto():
return $default(_that.id,_that.title,_that.body,_that.audience,_that.status,_that.respectQuietHours,_that.createdAt,_that.targetCount,_that.sentCount,_that.skippedCount,_that.failedCount,_that.route,_that.scheduledAt,_that.sentAt,_that.createdBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body,  PushAudienceDto audience,  String status,  bool respectQuietHours,  String createdAt,  int targetCount,  int sentCount,  int skippedCount,  int failedCount,  String? route,  String? scheduledAt,  String? sentAt,  String? createdBy)?  $default,) {final _that = this;
switch (_that) {
case _PushCampaignDto() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.audience,_that.status,_that.respectQuietHours,_that.createdAt,_that.targetCount,_that.sentCount,_that.skippedCount,_that.failedCount,_that.route,_that.scheduledAt,_that.sentAt,_that.createdBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushCampaignDto extends PushCampaignDto {
  const _PushCampaignDto({required this.id, required this.title, required this.body, required this.audience, required this.status, required this.respectQuietHours, required this.createdAt, this.targetCount = 0, this.sentCount = 0, this.skippedCount = 0, this.failedCount = 0, this.route, this.scheduledAt, this.sentAt, this.createdBy}): super._();
  factory _PushCampaignDto.fromJson(Map<String, dynamic> json) => _$PushCampaignDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String body;
@override final  PushAudienceDto audience;
@override final  String status;
@override final  bool respectQuietHours;
@override final  String createdAt;
@override@JsonKey() final  int targetCount;
@override@JsonKey() final  int sentCount;
@override@JsonKey() final  int skippedCount;
@override@JsonKey() final  int failedCount;
@override final  String? route;
@override final  String? scheduledAt;
@override final  String? sentAt;
@override final  String? createdBy;

/// Create a copy of PushCampaignDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushCampaignDtoCopyWith<_PushCampaignDto> get copyWith => __$PushCampaignDtoCopyWithImpl<_PushCampaignDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushCampaignDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushCampaignDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.status, status) || other.status == status)&&(identical(other.respectQuietHours, respectQuietHours) || other.respectQuietHours == respectQuietHours)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.targetCount, targetCount) || other.targetCount == targetCount)&&(identical(other.sentCount, sentCount) || other.sentCount == sentCount)&&(identical(other.skippedCount, skippedCount) || other.skippedCount == skippedCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.route, route) || other.route == route)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,audience,status,respectQuietHours,createdAt,targetCount,sentCount,skippedCount,failedCount,route,scheduledAt,sentAt,createdBy);
}

@override
String toString() {
    return 'PushCampaignDto(id: $id, title: $title, body: $body, audience: $audience, status: $status, respectQuietHours: $respectQuietHours, createdAt: $createdAt, targetCount: $targetCount, sentCount: $sentCount, skippedCount: $skippedCount, failedCount: $failedCount, route: $route, scheduledAt: $scheduledAt, sentAt: $sentAt, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class _$PushCampaignDtoCopyWith<$Res> implements $PushCampaignDtoCopyWith<$Res> {
  factory _$PushCampaignDtoCopyWith(_PushCampaignDto value, $Res Function(_PushCampaignDto) _then) = __$PushCampaignDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, PushAudienceDto audience, String status, bool respectQuietHours, String createdAt, int targetCount, int sentCount, int skippedCount, int failedCount, String? route, String? scheduledAt, String? sentAt, String? createdBy
});


@override $PushAudienceDtoCopyWith<$Res> get audience;

}
/// @nodoc
class __$PushCampaignDtoCopyWithImpl<$Res>
    implements _$PushCampaignDtoCopyWith<$Res> {
  __$PushCampaignDtoCopyWithImpl(this._self, this._then);

  final _PushCampaignDto _self;
  final $Res Function(_PushCampaignDto) _then;

/// Create a copy of PushCampaignDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? audience = null,Object? status = null,Object? respectQuietHours = null,Object? createdAt = null,Object? targetCount = null,Object? sentCount = null,Object? skippedCount = null,Object? failedCount = null,Object? route = freezed,Object? scheduledAt = freezed,Object? sentAt = freezed,Object? createdBy = freezed,}) {
  return _then(_PushCampaignDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as PushAudienceDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,respectQuietHours: null == respectQuietHours ? _self.respectQuietHours : respectQuietHours // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PushCampaignDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushAudienceDtoCopyWith<$Res> get audience {
  
  return $PushAudienceDtoCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// @nodoc
mixin _$PushTestResultDto {

 int get sent; int get failed; int get deferred; int get retryAfter;
/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushTestResultDtoCopyWith<PushTestResultDto> get copyWith => _$PushTestResultDtoCopyWithImpl<PushTestResultDto>(this as PushTestResultDto, _$identity);

  /// Serializes this PushTestResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushTestResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushTestResultDto&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.deferred, _this.deferred) || other.deferred == _this.deferred)&&(identical(other.retryAfter, _this.retryAfter) || other.retryAfter == _this.retryAfter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushTestResultDto;
  return Object.hash(runtimeType,_this.sent,_this.failed,_this.deferred,_this.retryAfter);
}

@override
String toString() {
  final _this = this as PushTestResultDto;
  return 'PushTestResultDto(sent: ${_this.sent}, failed: ${_this.failed}, deferred: ${_this.deferred}, retryAfter: ${_this.retryAfter})';
}


}

/// @nodoc
abstract mixin class $PushTestResultDtoCopyWith<$Res>  {
  factory $PushTestResultDtoCopyWith(PushTestResultDto value, $Res Function(PushTestResultDto) _then) = _$PushTestResultDtoCopyWithImpl;
@useResult
$Res call({
 int sent, int failed, int deferred, int retryAfter
});




}
/// @nodoc
class _$PushTestResultDtoCopyWithImpl<$Res>
    implements $PushTestResultDtoCopyWith<$Res> {
  _$PushTestResultDtoCopyWithImpl(this._self, this._then);

  final PushTestResultDto _self;
  final $Res Function(PushTestResultDto) _then;

/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sent = null,Object? failed = null,Object? deferred = null,Object? retryAfter = null,}) {
  return _then(PushTestResultDto(
sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,deferred: null == deferred ? _self.deferred : deferred // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushTestResultDto].
extension PushTestResultDtoPatterns on PushTestResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushTestResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushTestResultDto value)  $default,){
final _that = this;
switch (_that) {
case _PushTestResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushTestResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sent,  int failed,  int deferred,  int retryAfter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sent,  int failed,  int deferred,  int retryAfter)  $default,) {final _that = this;
switch (_that) {
case _PushTestResultDto():
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sent,  int failed,  int deferred,  int retryAfter)?  $default,) {final _that = this;
switch (_that) {
case _PushTestResultDto() when $default != null:
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushTestResultDto extends PushTestResultDto {
  const _PushTestResultDto({this.sent = 0, this.failed = 0, this.deferred = 0, this.retryAfter = 0}): super._();
  factory _PushTestResultDto.fromJson(Map<String, dynamic> json) => _$PushTestResultDtoFromJson(json);

@override@JsonKey() final  int sent;
@override@JsonKey() final  int failed;
@override@JsonKey() final  int deferred;
@override@JsonKey() final  int retryAfter;

/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushTestResultDtoCopyWith<_PushTestResultDto> get copyWith => __$PushTestResultDtoCopyWithImpl<_PushTestResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushTestResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushTestResultDto&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.deferred, deferred) || other.deferred == deferred)&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sent,failed,deferred,retryAfter);
}

@override
String toString() {
    return 'PushTestResultDto(sent: $sent, failed: $failed, deferred: $deferred, retryAfter: $retryAfter)';
}


}

/// @nodoc
abstract mixin class _$PushTestResultDtoCopyWith<$Res> implements $PushTestResultDtoCopyWith<$Res> {
  factory _$PushTestResultDtoCopyWith(_PushTestResultDto value, $Res Function(_PushTestResultDto) _then) = __$PushTestResultDtoCopyWithImpl;
@override @useResult
$Res call({
 int sent, int failed, int deferred, int retryAfter
});




}
/// @nodoc
class __$PushTestResultDtoCopyWithImpl<$Res>
    implements _$PushTestResultDtoCopyWith<$Res> {
  __$PushTestResultDtoCopyWithImpl(this._self, this._then);

  final _PushTestResultDto _self;
  final $Res Function(_PushTestResultDto) _then;

/// Create a copy of PushTestResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sent = null,Object? failed = null,Object? deferred = null,Object? retryAfter = null,}) {
  return _then(_PushTestResultDto(
sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,deferred: null == deferred ? _self.deferred : deferred // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PushGlobalConfigDto {

 bool get killSwitch; int get dailyCap; int get engagementDailyCap; int get maxPerMinute; int get defaultQuietStart; int get defaultQuietEnd; String get defaultTimezone; int get nudgeWindowStart; int get nudgeWindowEnd;
/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushGlobalConfigDtoCopyWith<PushGlobalConfigDto> get copyWith => _$PushGlobalConfigDtoCopyWithImpl<PushGlobalConfigDto>(this as PushGlobalConfigDto, _$identity);

  /// Serializes this PushGlobalConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushGlobalConfigDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushGlobalConfigDto&&(identical(other.killSwitch, _this.killSwitch) || other.killSwitch == _this.killSwitch)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap)&&(identical(other.engagementDailyCap, _this.engagementDailyCap) || other.engagementDailyCap == _this.engagementDailyCap)&&(identical(other.maxPerMinute, _this.maxPerMinute) || other.maxPerMinute == _this.maxPerMinute)&&(identical(other.defaultQuietStart, _this.defaultQuietStart) || other.defaultQuietStart == _this.defaultQuietStart)&&(identical(other.defaultQuietEnd, _this.defaultQuietEnd) || other.defaultQuietEnd == _this.defaultQuietEnd)&&(identical(other.defaultTimezone, _this.defaultTimezone) || other.defaultTimezone == _this.defaultTimezone)&&(identical(other.nudgeWindowStart, _this.nudgeWindowStart) || other.nudgeWindowStart == _this.nudgeWindowStart)&&(identical(other.nudgeWindowEnd, _this.nudgeWindowEnd) || other.nudgeWindowEnd == _this.nudgeWindowEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushGlobalConfigDto;
  return Object.hash(runtimeType,_this.killSwitch,_this.dailyCap,_this.engagementDailyCap,_this.maxPerMinute,_this.defaultQuietStart,_this.defaultQuietEnd,_this.defaultTimezone,_this.nudgeWindowStart,_this.nudgeWindowEnd);
}

@override
String toString() {
  final _this = this as PushGlobalConfigDto;
  return 'PushGlobalConfigDto(killSwitch: ${_this.killSwitch}, dailyCap: ${_this.dailyCap}, engagementDailyCap: ${_this.engagementDailyCap}, maxPerMinute: ${_this.maxPerMinute}, defaultQuietStart: ${_this.defaultQuietStart}, defaultQuietEnd: ${_this.defaultQuietEnd}, defaultTimezone: ${_this.defaultTimezone}, nudgeWindowStart: ${_this.nudgeWindowStart}, nudgeWindowEnd: ${_this.nudgeWindowEnd})';
}


}

/// @nodoc
abstract mixin class $PushGlobalConfigDtoCopyWith<$Res>  {
  factory $PushGlobalConfigDtoCopyWith(PushGlobalConfigDto value, $Res Function(PushGlobalConfigDto) _then) = _$PushGlobalConfigDtoCopyWithImpl;
@useResult
$Res call({
 bool killSwitch, int dailyCap, int engagementDailyCap, int maxPerMinute, int defaultQuietStart, int defaultQuietEnd, String defaultTimezone, int nudgeWindowStart, int nudgeWindowEnd
});




}
/// @nodoc
class _$PushGlobalConfigDtoCopyWithImpl<$Res>
    implements $PushGlobalConfigDtoCopyWith<$Res> {
  _$PushGlobalConfigDtoCopyWithImpl(this._self, this._then);

  final PushGlobalConfigDto _self;
  final $Res Function(PushGlobalConfigDto) _then;

/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? killSwitch = null,Object? dailyCap = null,Object? engagementDailyCap = null,Object? maxPerMinute = null,Object? defaultQuietStart = null,Object? defaultQuietEnd = null,Object? defaultTimezone = null,Object? nudgeWindowStart = null,Object? nudgeWindowEnd = null,}) {
  return _then(PushGlobalConfigDto(
killSwitch: null == killSwitch ? _self.killSwitch : killSwitch // ignore: cast_nullable_to_non_nullable
as bool,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,engagementDailyCap: null == engagementDailyCap ? _self.engagementDailyCap : engagementDailyCap // ignore: cast_nullable_to_non_nullable
as int,maxPerMinute: null == maxPerMinute ? _self.maxPerMinute : maxPerMinute // ignore: cast_nullable_to_non_nullable
as int,defaultQuietStart: null == defaultQuietStart ? _self.defaultQuietStart : defaultQuietStart // ignore: cast_nullable_to_non_nullable
as int,defaultQuietEnd: null == defaultQuietEnd ? _self.defaultQuietEnd : defaultQuietEnd // ignore: cast_nullable_to_non_nullable
as int,defaultTimezone: null == defaultTimezone ? _self.defaultTimezone : defaultTimezone // ignore: cast_nullable_to_non_nullable
as String,nudgeWindowStart: null == nudgeWindowStart ? _self.nudgeWindowStart : nudgeWindowStart // ignore: cast_nullable_to_non_nullable
as int,nudgeWindowEnd: null == nudgeWindowEnd ? _self.nudgeWindowEnd : nudgeWindowEnd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushGlobalConfigDto].
extension PushGlobalConfigDtoPatterns on PushGlobalConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushGlobalConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushGlobalConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _PushGlobalConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushGlobalConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool killSwitch,  int dailyCap,  int engagementDailyCap,  int maxPerMinute,  int defaultQuietStart,  int defaultQuietEnd,  String defaultTimezone,  int nudgeWindowStart,  int nudgeWindowEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool killSwitch,  int dailyCap,  int engagementDailyCap,  int maxPerMinute,  int defaultQuietStart,  int defaultQuietEnd,  String defaultTimezone,  int nudgeWindowStart,  int nudgeWindowEnd)  $default,) {final _that = this;
switch (_that) {
case _PushGlobalConfigDto():
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool killSwitch,  int dailyCap,  int engagementDailyCap,  int maxPerMinute,  int defaultQuietStart,  int defaultQuietEnd,  String defaultTimezone,  int nudgeWindowStart,  int nudgeWindowEnd)?  $default,) {final _that = this;
switch (_that) {
case _PushGlobalConfigDto() when $default != null:
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushGlobalConfigDto extends PushGlobalConfigDto {
  const _PushGlobalConfigDto({this.killSwitch = false, this.dailyCap = 6, this.engagementDailyCap = 1, this.maxPerMinute = 6000, this.defaultQuietStart = 22, this.defaultQuietEnd = 8, this.defaultTimezone = 'Asia/Kolkata', this.nudgeWindowStart = 10, this.nudgeWindowEnd = 20}): super._();
  factory _PushGlobalConfigDto.fromJson(Map<String, dynamic> json) => _$PushGlobalConfigDtoFromJson(json);

@override@JsonKey() final  bool killSwitch;
@override@JsonKey() final  int dailyCap;
@override@JsonKey() final  int engagementDailyCap;
@override@JsonKey() final  int maxPerMinute;
@override@JsonKey() final  int defaultQuietStart;
@override@JsonKey() final  int defaultQuietEnd;
@override@JsonKey() final  String defaultTimezone;
@override@JsonKey() final  int nudgeWindowStart;
@override@JsonKey() final  int nudgeWindowEnd;

/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushGlobalConfigDtoCopyWith<_PushGlobalConfigDto> get copyWith => __$PushGlobalConfigDtoCopyWithImpl<_PushGlobalConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushGlobalConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushGlobalConfigDto&&(identical(other.killSwitch, killSwitch) || other.killSwitch == killSwitch)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap)&&(identical(other.engagementDailyCap, engagementDailyCap) || other.engagementDailyCap == engagementDailyCap)&&(identical(other.maxPerMinute, maxPerMinute) || other.maxPerMinute == maxPerMinute)&&(identical(other.defaultQuietStart, defaultQuietStart) || other.defaultQuietStart == defaultQuietStart)&&(identical(other.defaultQuietEnd, defaultQuietEnd) || other.defaultQuietEnd == defaultQuietEnd)&&(identical(other.defaultTimezone, defaultTimezone) || other.defaultTimezone == defaultTimezone)&&(identical(other.nudgeWindowStart, nudgeWindowStart) || other.nudgeWindowStart == nudgeWindowStart)&&(identical(other.nudgeWindowEnd, nudgeWindowEnd) || other.nudgeWindowEnd == nudgeWindowEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,killSwitch,dailyCap,engagementDailyCap,maxPerMinute,defaultQuietStart,defaultQuietEnd,defaultTimezone,nudgeWindowStart,nudgeWindowEnd);
}

@override
String toString() {
    return 'PushGlobalConfigDto(killSwitch: $killSwitch, dailyCap: $dailyCap, engagementDailyCap: $engagementDailyCap, maxPerMinute: $maxPerMinute, defaultQuietStart: $defaultQuietStart, defaultQuietEnd: $defaultQuietEnd, defaultTimezone: $defaultTimezone, nudgeWindowStart: $nudgeWindowStart, nudgeWindowEnd: $nudgeWindowEnd)';
}


}

/// @nodoc
abstract mixin class _$PushGlobalConfigDtoCopyWith<$Res> implements $PushGlobalConfigDtoCopyWith<$Res> {
  factory _$PushGlobalConfigDtoCopyWith(_PushGlobalConfigDto value, $Res Function(_PushGlobalConfigDto) _then) = __$PushGlobalConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 bool killSwitch, int dailyCap, int engagementDailyCap, int maxPerMinute, int defaultQuietStart, int defaultQuietEnd, String defaultTimezone, int nudgeWindowStart, int nudgeWindowEnd
});




}
/// @nodoc
class __$PushGlobalConfigDtoCopyWithImpl<$Res>
    implements _$PushGlobalConfigDtoCopyWith<$Res> {
  __$PushGlobalConfigDtoCopyWithImpl(this._self, this._then);

  final _PushGlobalConfigDto _self;
  final $Res Function(_PushGlobalConfigDto) _then;

/// Create a copy of PushGlobalConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? killSwitch = null,Object? dailyCap = null,Object? engagementDailyCap = null,Object? maxPerMinute = null,Object? defaultQuietStart = null,Object? defaultQuietEnd = null,Object? defaultTimezone = null,Object? nudgeWindowStart = null,Object? nudgeWindowEnd = null,}) {
  return _then(_PushGlobalConfigDto(
killSwitch: null == killSwitch ? _self.killSwitch : killSwitch // ignore: cast_nullable_to_non_nullable
as bool,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,engagementDailyCap: null == engagementDailyCap ? _self.engagementDailyCap : engagementDailyCap // ignore: cast_nullable_to_non_nullable
as int,maxPerMinute: null == maxPerMinute ? _self.maxPerMinute : maxPerMinute // ignore: cast_nullable_to_non_nullable
as int,defaultQuietStart: null == defaultQuietStart ? _self.defaultQuietStart : defaultQuietStart // ignore: cast_nullable_to_non_nullable
as int,defaultQuietEnd: null == defaultQuietEnd ? _self.defaultQuietEnd : defaultQuietEnd // ignore: cast_nullable_to_non_nullable
as int,defaultTimezone: null == defaultTimezone ? _self.defaultTimezone : defaultTimezone // ignore: cast_nullable_to_non_nullable
as String,nudgeWindowStart: null == nudgeWindowStart ? _self.nudgeWindowStart : nudgeWindowStart // ignore: cast_nullable_to_non_nullable
as int,nudgeWindowEnd: null == nudgeWindowEnd ? _self.nudgeWindowEnd : nudgeWindowEnd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PushStatsRowDto {

 String get source; String get kind; String get status; int get n; int get opened;
/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsRowDtoCopyWith<PushStatsRowDto> get copyWith => _$PushStatsRowDtoCopyWithImpl<PushStatsRowDto>(this as PushStatsRowDto, _$identity);

  /// Serializes this PushStatsRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PushStatsRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStatsRowDto&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.opened, _this.opened) || other.opened == _this.opened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PushStatsRowDto;
  return Object.hash(runtimeType,_this.source,_this.kind,_this.status,_this.n,_this.opened);
}

@override
String toString() {
  final _this = this as PushStatsRowDto;
  return 'PushStatsRowDto(source: ${_this.source}, kind: ${_this.kind}, status: ${_this.status}, n: ${_this.n}, opened: ${_this.opened})';
}


}

/// @nodoc
abstract mixin class $PushStatsRowDtoCopyWith<$Res>  {
  factory $PushStatsRowDtoCopyWith(PushStatsRowDto value, $Res Function(PushStatsRowDto) _then) = _$PushStatsRowDtoCopyWithImpl;
@useResult
$Res call({
 String source, String kind, String status, int n, int opened
});




}
/// @nodoc
class _$PushStatsRowDtoCopyWithImpl<$Res>
    implements $PushStatsRowDtoCopyWith<$Res> {
  _$PushStatsRowDtoCopyWithImpl(this._self, this._then);

  final PushStatsRowDto _self;
  final $Res Function(PushStatsRowDto) _then;

/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? n = null,Object? opened = null,}) {
  return _then(PushStatsRowDto(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStatsRowDto].
extension PushStatsRowDtoPatterns on PushStatsRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStatsRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStatsRowDto value)  $default,){
final _that = this;
switch (_that) {
case _PushStatsRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStatsRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int n,  int opened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.n,_that.opened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int n,  int opened)  $default,) {final _that = this;
switch (_that) {
case _PushStatsRowDto():
return $default(_that.source,_that.kind,_that.status,_that.n,_that.opened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String kind,  String status,  int n,  int opened)?  $default,) {final _that = this;
switch (_that) {
case _PushStatsRowDto() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.n,_that.opened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PushStatsRowDto extends PushStatsRowDto {
  const _PushStatsRowDto({required this.source, required this.kind, required this.status, this.n = 0, this.opened = 0}): super._();
  factory _PushStatsRowDto.fromJson(Map<String, dynamic> json) => _$PushStatsRowDtoFromJson(json);

@override final  String source;
@override final  String kind;
@override final  String status;
@override@JsonKey() final  int n;
@override@JsonKey() final  int opened;

/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsRowDtoCopyWith<_PushStatsRowDto> get copyWith => __$PushStatsRowDtoCopyWithImpl<_PushStatsRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PushStatsRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStatsRowDto&&(identical(other.source, source) || other.source == source)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.n, n) || other.n == n)&&(identical(other.opened, opened) || other.opened == opened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,kind,status,n,opened);
}

@override
String toString() {
    return 'PushStatsRowDto(source: $source, kind: $kind, status: $status, n: $n, opened: $opened)';
}


}

/// @nodoc
abstract mixin class _$PushStatsRowDtoCopyWith<$Res> implements $PushStatsRowDtoCopyWith<$Res> {
  factory _$PushStatsRowDtoCopyWith(_PushStatsRowDto value, $Res Function(_PushStatsRowDto) _then) = __$PushStatsRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String source, String kind, String status, int n, int opened
});




}
/// @nodoc
class __$PushStatsRowDtoCopyWithImpl<$Res>
    implements _$PushStatsRowDtoCopyWith<$Res> {
  __$PushStatsRowDtoCopyWithImpl(this._self, this._then);

  final _PushStatsRowDto _self;
  final $Res Function(_PushStatsRowDto) _then;

/// Create a copy of PushStatsRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? n = null,Object? opened = null,}) {
  return _then(_PushStatsRowDto(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
