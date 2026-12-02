// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_admin.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PushAudience {

 PushAudienceType get type; List<String> get ids;
/// Create a copy of PushAudience
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushAudienceCopyWith<PushAudience> get copyWith => _$PushAudienceCopyWithImpl<PushAudience>(this as PushAudience, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushAudience;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushAudience&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}


@override
int get hashCode {
  final _this = this as PushAudience;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as PushAudience;
  return 'PushAudience(type: ${_this.type}, ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $PushAudienceCopyWith<$Res>  {
  factory $PushAudienceCopyWith(PushAudience value, $Res Function(PushAudience) _then) = _$PushAudienceCopyWithImpl;
@useResult
$Res call({
 PushAudienceType type, List<String> ids
});




}
/// @nodoc
class _$PushAudienceCopyWithImpl<$Res>
    implements $PushAudienceCopyWith<$Res> {
  _$PushAudienceCopyWithImpl(this._self, this._then);

  final PushAudience _self;
  final $Res Function(PushAudience) _then;

/// Create a copy of PushAudience
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? ids = null,}) {
  return _then(PushAudience(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PushAudienceType,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushAudience].
extension PushAudiencePatterns on PushAudience {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushAudience value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushAudience() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushAudience value)  $default,){
final _that = this;
switch (_that) {
case _PushAudience():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushAudience value)?  $default,){
final _that = this;
switch (_that) {
case _PushAudience() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PushAudienceType type,  List<String> ids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushAudience() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PushAudienceType type,  List<String> ids)  $default,) {final _that = this;
switch (_that) {
case _PushAudience():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PushAudienceType type,  List<String> ids)?  $default,) {final _that = this;
switch (_that) {
case _PushAudience() when $default != null:
return $default(_that.type,_that.ids);case _:
  return null;

}
}

}

/// @nodoc


class _PushAudience implements PushAudience {
  const _PushAudience({required this.type,  List<String> ids = const <String>[]}): _ids = ids;
  

@override final  PushAudienceType type;
 final  List<String> _ids;
@override@JsonKey() List<String> get ids {
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ids);
}


/// Create a copy of PushAudience
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushAudienceCopyWith<_PushAudience> get copyWith => __$PushAudienceCopyWithImpl<_PushAudience>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushAudience&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.ids, _ids));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'PushAudience(type: $type, ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$PushAudienceCopyWith<$Res> implements $PushAudienceCopyWith<$Res> {
  factory _$PushAudienceCopyWith(_PushAudience value, $Res Function(_PushAudience) _then) = __$PushAudienceCopyWithImpl;
@override @useResult
$Res call({
 PushAudienceType type, List<String> ids
});




}
/// @nodoc
class __$PushAudienceCopyWithImpl<$Res>
    implements _$PushAudienceCopyWith<$Res> {
  __$PushAudienceCopyWithImpl(this._self, this._then);

  final _PushAudience _self;
  final $Res Function(_PushAudience) _then;

/// Create a copy of PushAudience
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? ids = null,}) {
  return _then(_PushAudience(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PushAudienceType,ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$PushCampaign {

 String get id; String get title; String get body; PushAudience get audience; PushCampaignStatus get status; bool get respectQuietHours; int get targetCount; int get sentCount; int get skippedCount; int get failedCount; DateTime get createdAt; String? get route; DateTime? get scheduledAt; DateTime? get sentAt; String? get createdBy;
/// Create a copy of PushCampaign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushCampaignCopyWith<PushCampaign> get copyWith => _$PushCampaignCopyWithImpl<PushCampaign>(this as PushCampaign, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushCampaign;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushCampaign&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.respectQuietHours, _this.respectQuietHours) || other.respectQuietHours == _this.respectQuietHours)&&(identical(other.targetCount, _this.targetCount) || other.targetCount == _this.targetCount)&&(identical(other.sentCount, _this.sentCount) || other.sentCount == _this.sentCount)&&(identical(other.skippedCount, _this.skippedCount) || other.skippedCount == _this.skippedCount)&&(identical(other.failedCount, _this.failedCount) || other.failedCount == _this.failedCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy));
}


@override
int get hashCode {
  final _this = this as PushCampaign;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.audience,_this.status,_this.respectQuietHours,_this.targetCount,_this.sentCount,_this.skippedCount,_this.failedCount,_this.createdAt,_this.route,_this.scheduledAt,_this.sentAt,_this.createdBy);
}

@override
String toString() {
  final _this = this as PushCampaign;
  return 'PushCampaign(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, audience: ${_this.audience}, status: ${_this.status}, respectQuietHours: ${_this.respectQuietHours}, targetCount: ${_this.targetCount}, sentCount: ${_this.sentCount}, skippedCount: ${_this.skippedCount}, failedCount: ${_this.failedCount}, createdAt: ${_this.createdAt}, route: ${_this.route}, scheduledAt: ${_this.scheduledAt}, sentAt: ${_this.sentAt}, createdBy: ${_this.createdBy})';
}


}

/// @nodoc
abstract mixin class $PushCampaignCopyWith<$Res>  {
  factory $PushCampaignCopyWith(PushCampaign value, $Res Function(PushCampaign) _then) = _$PushCampaignCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, PushAudience audience, PushCampaignStatus status, bool respectQuietHours, int targetCount, int sentCount, int skippedCount, int failedCount, DateTime createdAt, String? route, DateTime? scheduledAt, DateTime? sentAt, String? createdBy
});


$PushAudienceCopyWith<$Res> get audience;

}
/// @nodoc
class _$PushCampaignCopyWithImpl<$Res>
    implements $PushCampaignCopyWith<$Res> {
  _$PushCampaignCopyWithImpl(this._self, this._then);

  final PushCampaign _self;
  final $Res Function(PushCampaign) _then;

/// Create a copy of PushCampaign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? audience = null,Object? status = null,Object? respectQuietHours = null,Object? targetCount = null,Object? sentCount = null,Object? skippedCount = null,Object? failedCount = null,Object? createdAt = null,Object? route = freezed,Object? scheduledAt = freezed,Object? sentAt = freezed,Object? createdBy = freezed,}) {
  return _then(PushCampaign(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as PushAudience,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PushCampaignStatus,respectQuietHours: null == respectQuietHours ? _self.respectQuietHours : respectQuietHours // ignore: cast_nullable_to_non_nullable
as bool,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PushCampaign
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushAudienceCopyWith<$Res> get audience {
  
  return $PushAudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// Adds pattern-matching-related methods to [PushCampaign].
extension PushCampaignPatterns on PushCampaign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushCampaign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushCampaign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushCampaign value)  $default,){
final _that = this;
switch (_that) {
case _PushCampaign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushCampaign value)?  $default,){
final _that = this;
switch (_that) {
case _PushCampaign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body,  PushAudience audience,  PushCampaignStatus status,  bool respectQuietHours,  int targetCount,  int sentCount,  int skippedCount,  int failedCount,  DateTime createdAt,  String? route,  DateTime? scheduledAt,  DateTime? sentAt,  String? createdBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushCampaign() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.audience,_that.status,_that.respectQuietHours,_that.targetCount,_that.sentCount,_that.skippedCount,_that.failedCount,_that.createdAt,_that.route,_that.scheduledAt,_that.sentAt,_that.createdBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body,  PushAudience audience,  PushCampaignStatus status,  bool respectQuietHours,  int targetCount,  int sentCount,  int skippedCount,  int failedCount,  DateTime createdAt,  String? route,  DateTime? scheduledAt,  DateTime? sentAt,  String? createdBy)  $default,) {final _that = this;
switch (_that) {
case _PushCampaign():
return $default(_that.id,_that.title,_that.body,_that.audience,_that.status,_that.respectQuietHours,_that.targetCount,_that.sentCount,_that.skippedCount,_that.failedCount,_that.createdAt,_that.route,_that.scheduledAt,_that.sentAt,_that.createdBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body,  PushAudience audience,  PushCampaignStatus status,  bool respectQuietHours,  int targetCount,  int sentCount,  int skippedCount,  int failedCount,  DateTime createdAt,  String? route,  DateTime? scheduledAt,  DateTime? sentAt,  String? createdBy)?  $default,) {final _that = this;
switch (_that) {
case _PushCampaign() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.audience,_that.status,_that.respectQuietHours,_that.targetCount,_that.sentCount,_that.skippedCount,_that.failedCount,_that.createdAt,_that.route,_that.scheduledAt,_that.sentAt,_that.createdBy);case _:
  return null;

}
}

}

/// @nodoc


class _PushCampaign implements PushCampaign {
  const _PushCampaign({required this.id, required this.title, required this.body, required this.audience, required this.status, required this.respectQuietHours, required this.targetCount, required this.sentCount, required this.skippedCount, required this.failedCount, required this.createdAt, this.route, this.scheduledAt, this.sentAt, this.createdBy});
  

@override final  String id;
@override final  String title;
@override final  String body;
@override final  PushAudience audience;
@override final  PushCampaignStatus status;
@override final  bool respectQuietHours;
@override final  int targetCount;
@override final  int sentCount;
@override final  int skippedCount;
@override final  int failedCount;
@override final  DateTime createdAt;
@override final  String? route;
@override final  DateTime? scheduledAt;
@override final  DateTime? sentAt;
@override final  String? createdBy;

/// Create a copy of PushCampaign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushCampaignCopyWith<_PushCampaign> get copyWith => __$PushCampaignCopyWithImpl<_PushCampaign>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushCampaign&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.status, status) || other.status == status)&&(identical(other.respectQuietHours, respectQuietHours) || other.respectQuietHours == respectQuietHours)&&(identical(other.targetCount, targetCount) || other.targetCount == targetCount)&&(identical(other.sentCount, sentCount) || other.sentCount == sentCount)&&(identical(other.skippedCount, skippedCount) || other.skippedCount == skippedCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.route, route) || other.route == route)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,audience,status,respectQuietHours,targetCount,sentCount,skippedCount,failedCount,createdAt,route,scheduledAt,sentAt,createdBy);
}

@override
String toString() {
    return 'PushCampaign(id: $id, title: $title, body: $body, audience: $audience, status: $status, respectQuietHours: $respectQuietHours, targetCount: $targetCount, sentCount: $sentCount, skippedCount: $skippedCount, failedCount: $failedCount, createdAt: $createdAt, route: $route, scheduledAt: $scheduledAt, sentAt: $sentAt, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class _$PushCampaignCopyWith<$Res> implements $PushCampaignCopyWith<$Res> {
  factory _$PushCampaignCopyWith(_PushCampaign value, $Res Function(_PushCampaign) _then) = __$PushCampaignCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, PushAudience audience, PushCampaignStatus status, bool respectQuietHours, int targetCount, int sentCount, int skippedCount, int failedCount, DateTime createdAt, String? route, DateTime? scheduledAt, DateTime? sentAt, String? createdBy
});


@override $PushAudienceCopyWith<$Res> get audience;

}
/// @nodoc
class __$PushCampaignCopyWithImpl<$Res>
    implements _$PushCampaignCopyWith<$Res> {
  __$PushCampaignCopyWithImpl(this._self, this._then);

  final _PushCampaign _self;
  final $Res Function(_PushCampaign) _then;

/// Create a copy of PushCampaign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? audience = null,Object? status = null,Object? respectQuietHours = null,Object? targetCount = null,Object? sentCount = null,Object? skippedCount = null,Object? failedCount = null,Object? createdAt = null,Object? route = freezed,Object? scheduledAt = freezed,Object? sentAt = freezed,Object? createdBy = freezed,}) {
  return _then(_PushCampaign(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as PushAudience,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PushCampaignStatus,respectQuietHours: null == respectQuietHours ? _self.respectQuietHours : respectQuietHours // ignore: cast_nullable_to_non_nullable
as bool,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PushCampaign
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushAudienceCopyWith<$Res> get audience {
  
  return $PushAudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}

/// @nodoc
mixin _$PushCampaignInput {

 String get title; String get body; PushAudience get audience; bool get respectQuietHours; String? get route; DateTime? get scheduledAt;
/// Create a copy of PushCampaignInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushCampaignInputCopyWith<PushCampaignInput> get copyWith => _$PushCampaignInputCopyWithImpl<PushCampaignInput>(this as PushCampaignInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushCampaignInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushCampaignInput&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.respectQuietHours, _this.respectQuietHours) || other.respectQuietHours == _this.respectQuietHours)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt));
}


@override
int get hashCode {
  final _this = this as PushCampaignInput;
  return Object.hash(runtimeType,_this.title,_this.body,_this.audience,_this.respectQuietHours,_this.route,_this.scheduledAt);
}

@override
String toString() {
  final _this = this as PushCampaignInput;
  return 'PushCampaignInput(title: ${_this.title}, body: ${_this.body}, audience: ${_this.audience}, respectQuietHours: ${_this.respectQuietHours}, route: ${_this.route}, scheduledAt: ${_this.scheduledAt})';
}


}

/// @nodoc
abstract mixin class $PushCampaignInputCopyWith<$Res>  {
  factory $PushCampaignInputCopyWith(PushCampaignInput value, $Res Function(PushCampaignInput) _then) = _$PushCampaignInputCopyWithImpl;
@useResult
$Res call({
 String title, String body, PushAudience audience, bool respectQuietHours, String? route, DateTime? scheduledAt
});


$PushAudienceCopyWith<$Res> get audience;

}
/// @nodoc
class _$PushCampaignInputCopyWithImpl<$Res>
    implements $PushCampaignInputCopyWith<$Res> {
  _$PushCampaignInputCopyWithImpl(this._self, this._then);

  final PushCampaignInput _self;
  final $Res Function(PushCampaignInput) _then;

/// Create a copy of PushCampaignInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? body = null,Object? audience = null,Object? respectQuietHours = null,Object? route = freezed,Object? scheduledAt = freezed,}) {
  return _then(PushCampaignInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as PushAudience,respectQuietHours: null == respectQuietHours ? _self.respectQuietHours : respectQuietHours // ignore: cast_nullable_to_non_nullable
as bool,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of PushCampaignInput
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushAudienceCopyWith<$Res> get audience {
  
  return $PushAudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// Adds pattern-matching-related methods to [PushCampaignInput].
extension PushCampaignInputPatterns on PushCampaignInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushCampaignInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushCampaignInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushCampaignInput value)  $default,){
final _that = this;
switch (_that) {
case _PushCampaignInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushCampaignInput value)?  $default,){
final _that = this;
switch (_that) {
case _PushCampaignInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String body,  PushAudience audience,  bool respectQuietHours,  String? route,  DateTime? scheduledAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushCampaignInput() when $default != null:
return $default(_that.title,_that.body,_that.audience,_that.respectQuietHours,_that.route,_that.scheduledAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String body,  PushAudience audience,  bool respectQuietHours,  String? route,  DateTime? scheduledAt)  $default,) {final _that = this;
switch (_that) {
case _PushCampaignInput():
return $default(_that.title,_that.body,_that.audience,_that.respectQuietHours,_that.route,_that.scheduledAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String body,  PushAudience audience,  bool respectQuietHours,  String? route,  DateTime? scheduledAt)?  $default,) {final _that = this;
switch (_that) {
case _PushCampaignInput() when $default != null:
return $default(_that.title,_that.body,_that.audience,_that.respectQuietHours,_that.route,_that.scheduledAt);case _:
  return null;

}
}

}

/// @nodoc


class _PushCampaignInput implements PushCampaignInput {
  const _PushCampaignInput({required this.title, required this.body, required this.audience, required this.respectQuietHours, this.route, this.scheduledAt});
  

@override final  String title;
@override final  String body;
@override final  PushAudience audience;
@override final  bool respectQuietHours;
@override final  String? route;
@override final  DateTime? scheduledAt;

/// Create a copy of PushCampaignInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushCampaignInputCopyWith<_PushCampaignInput> get copyWith => __$PushCampaignInputCopyWithImpl<_PushCampaignInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushCampaignInput&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.respectQuietHours, respectQuietHours) || other.respectQuietHours == respectQuietHours)&&(identical(other.route, route) || other.route == route)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,body,audience,respectQuietHours,route,scheduledAt);
}

@override
String toString() {
    return 'PushCampaignInput(title: $title, body: $body, audience: $audience, respectQuietHours: $respectQuietHours, route: $route, scheduledAt: $scheduledAt)';
}


}

/// @nodoc
abstract mixin class _$PushCampaignInputCopyWith<$Res> implements $PushCampaignInputCopyWith<$Res> {
  factory _$PushCampaignInputCopyWith(_PushCampaignInput value, $Res Function(_PushCampaignInput) _then) = __$PushCampaignInputCopyWithImpl;
@override @useResult
$Res call({
 String title, String body, PushAudience audience, bool respectQuietHours, String? route, DateTime? scheduledAt
});


@override $PushAudienceCopyWith<$Res> get audience;

}
/// @nodoc
class __$PushCampaignInputCopyWithImpl<$Res>
    implements _$PushCampaignInputCopyWith<$Res> {
  __$PushCampaignInputCopyWithImpl(this._self, this._then);

  final _PushCampaignInput _self;
  final $Res Function(_PushCampaignInput) _then;

/// Create a copy of PushCampaignInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,Object? audience = null,Object? respectQuietHours = null,Object? route = freezed,Object? scheduledAt = freezed,}) {
  return _then(_PushCampaignInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as PushAudience,respectQuietHours: null == respectQuietHours ? _self.respectQuietHours : respectQuietHours // ignore: cast_nullable_to_non_nullable
as bool,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of PushCampaignInput
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushAudienceCopyWith<$Res> get audience {
  
  return $PushAudienceCopyWith<$Res>(_self.audience, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}

/// @nodoc
mixin _$PushTestInput {

 String get title; String get body; String? get route;
/// Create a copy of PushTestInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushTestInputCopyWith<PushTestInput> get copyWith => _$PushTestInputCopyWithImpl<PushTestInput>(this as PushTestInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushTestInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushTestInput&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.route, _this.route) || other.route == _this.route));
}


@override
int get hashCode {
  final _this = this as PushTestInput;
  return Object.hash(runtimeType,_this.title,_this.body,_this.route);
}

@override
String toString() {
  final _this = this as PushTestInput;
  return 'PushTestInput(title: ${_this.title}, body: ${_this.body}, route: ${_this.route})';
}


}

/// @nodoc
abstract mixin class $PushTestInputCopyWith<$Res>  {
  factory $PushTestInputCopyWith(PushTestInput value, $Res Function(PushTestInput) _then) = _$PushTestInputCopyWithImpl;
@useResult
$Res call({
 String title, String body, String? route
});




}
/// @nodoc
class _$PushTestInputCopyWithImpl<$Res>
    implements $PushTestInputCopyWith<$Res> {
  _$PushTestInputCopyWithImpl(this._self, this._then);

  final PushTestInput _self;
  final $Res Function(PushTestInput) _then;

/// Create a copy of PushTestInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? body = null,Object? route = freezed,}) {
  return _then(PushTestInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PushTestInput].
extension PushTestInputPatterns on PushTestInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushTestInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushTestInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushTestInput value)  $default,){
final _that = this;
switch (_that) {
case _PushTestInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushTestInput value)?  $default,){
final _that = this;
switch (_that) {
case _PushTestInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String body,  String? route)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushTestInput() when $default != null:
return $default(_that.title,_that.body,_that.route);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String body,  String? route)  $default,) {final _that = this;
switch (_that) {
case _PushTestInput():
return $default(_that.title,_that.body,_that.route);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String body,  String? route)?  $default,) {final _that = this;
switch (_that) {
case _PushTestInput() when $default != null:
return $default(_that.title,_that.body,_that.route);case _:
  return null;

}
}

}

/// @nodoc


class _PushTestInput implements PushTestInput {
  const _PushTestInput({required this.title, required this.body, this.route});
  

@override final  String title;
@override final  String body;
@override final  String? route;

/// Create a copy of PushTestInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushTestInputCopyWith<_PushTestInput> get copyWith => __$PushTestInputCopyWithImpl<_PushTestInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushTestInput&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.route, route) || other.route == route));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,body,route);
}

@override
String toString() {
    return 'PushTestInput(title: $title, body: $body, route: $route)';
}


}

/// @nodoc
abstract mixin class _$PushTestInputCopyWith<$Res> implements $PushTestInputCopyWith<$Res> {
  factory _$PushTestInputCopyWith(_PushTestInput value, $Res Function(_PushTestInput) _then) = __$PushTestInputCopyWithImpl;
@override @useResult
$Res call({
 String title, String body, String? route
});




}
/// @nodoc
class __$PushTestInputCopyWithImpl<$Res>
    implements _$PushTestInputCopyWith<$Res> {
  __$PushTestInputCopyWithImpl(this._self, this._then);

  final _PushTestInput _self;
  final $Res Function(_PushTestInput) _then;

/// Create a copy of PushTestInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,Object? route = freezed,}) {
  return _then(_PushTestInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$PushTestResult {

 int get sent; int get failed; int get deferred; int get retryAfter;
/// Create a copy of PushTestResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushTestResultCopyWith<PushTestResult> get copyWith => _$PushTestResultCopyWithImpl<PushTestResult>(this as PushTestResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushTestResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushTestResult&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.deferred, _this.deferred) || other.deferred == _this.deferred)&&(identical(other.retryAfter, _this.retryAfter) || other.retryAfter == _this.retryAfter));
}


@override
int get hashCode {
  final _this = this as PushTestResult;
  return Object.hash(runtimeType,_this.sent,_this.failed,_this.deferred,_this.retryAfter);
}

@override
String toString() {
  final _this = this as PushTestResult;
  return 'PushTestResult(sent: ${_this.sent}, failed: ${_this.failed}, deferred: ${_this.deferred}, retryAfter: ${_this.retryAfter})';
}


}

/// @nodoc
abstract mixin class $PushTestResultCopyWith<$Res>  {
  factory $PushTestResultCopyWith(PushTestResult value, $Res Function(PushTestResult) _then) = _$PushTestResultCopyWithImpl;
@useResult
$Res call({
 int sent, int failed, int deferred, int retryAfter
});




}
/// @nodoc
class _$PushTestResultCopyWithImpl<$Res>
    implements $PushTestResultCopyWith<$Res> {
  _$PushTestResultCopyWithImpl(this._self, this._then);

  final PushTestResult _self;
  final $Res Function(PushTestResult) _then;

/// Create a copy of PushTestResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sent = null,Object? failed = null,Object? deferred = null,Object? retryAfter = null,}) {
  return _then(PushTestResult(
sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,deferred: null == deferred ? _self.deferred : deferred // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushTestResult].
extension PushTestResultPatterns on PushTestResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushTestResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushTestResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushTestResult value)  $default,){
final _that = this;
switch (_that) {
case _PushTestResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushTestResult value)?  $default,){
final _that = this;
switch (_that) {
case _PushTestResult() when $default != null:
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
case _PushTestResult() when $default != null:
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
case _PushTestResult():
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
case _PushTestResult() when $default != null:
return $default(_that.sent,_that.failed,_that.deferred,_that.retryAfter);case _:
  return null;

}
}

}

/// @nodoc


class _PushTestResult implements PushTestResult {
  const _PushTestResult({this.sent = 0, this.failed = 0, this.deferred = 0, this.retryAfter = 0});
  

@override@JsonKey() final  int sent;
@override@JsonKey() final  int failed;
@override@JsonKey() final  int deferred;
@override@JsonKey() final  int retryAfter;

/// Create a copy of PushTestResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushTestResultCopyWith<_PushTestResult> get copyWith => __$PushTestResultCopyWithImpl<_PushTestResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushTestResult&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.deferred, deferred) || other.deferred == deferred)&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sent,failed,deferred,retryAfter);
}

@override
String toString() {
    return 'PushTestResult(sent: $sent, failed: $failed, deferred: $deferred, retryAfter: $retryAfter)';
}


}

/// @nodoc
abstract mixin class _$PushTestResultCopyWith<$Res> implements $PushTestResultCopyWith<$Res> {
  factory _$PushTestResultCopyWith(_PushTestResult value, $Res Function(_PushTestResult) _then) = __$PushTestResultCopyWithImpl;
@override @useResult
$Res call({
 int sent, int failed, int deferred, int retryAfter
});




}
/// @nodoc
class __$PushTestResultCopyWithImpl<$Res>
    implements _$PushTestResultCopyWith<$Res> {
  __$PushTestResultCopyWithImpl(this._self, this._then);

  final _PushTestResult _self;
  final $Res Function(_PushTestResult) _then;

/// Create a copy of PushTestResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sent = null,Object? failed = null,Object? deferred = null,Object? retryAfter = null,}) {
  return _then(_PushTestResult(
sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,deferred: null == deferred ? _self.deferred : deferred // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PushGlobalConfig {

 bool get killSwitch; int get dailyCap; int get engagementDailyCap; int get maxPerMinute; int get defaultQuietStart; int get defaultQuietEnd; String get defaultTimezone; int get nudgeWindowStart; int get nudgeWindowEnd;
/// Create a copy of PushGlobalConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushGlobalConfigCopyWith<PushGlobalConfig> get copyWith => _$PushGlobalConfigCopyWithImpl<PushGlobalConfig>(this as PushGlobalConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushGlobalConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushGlobalConfig&&(identical(other.killSwitch, _this.killSwitch) || other.killSwitch == _this.killSwitch)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap)&&(identical(other.engagementDailyCap, _this.engagementDailyCap) || other.engagementDailyCap == _this.engagementDailyCap)&&(identical(other.maxPerMinute, _this.maxPerMinute) || other.maxPerMinute == _this.maxPerMinute)&&(identical(other.defaultQuietStart, _this.defaultQuietStart) || other.defaultQuietStart == _this.defaultQuietStart)&&(identical(other.defaultQuietEnd, _this.defaultQuietEnd) || other.defaultQuietEnd == _this.defaultQuietEnd)&&(identical(other.defaultTimezone, _this.defaultTimezone) || other.defaultTimezone == _this.defaultTimezone)&&(identical(other.nudgeWindowStart, _this.nudgeWindowStart) || other.nudgeWindowStart == _this.nudgeWindowStart)&&(identical(other.nudgeWindowEnd, _this.nudgeWindowEnd) || other.nudgeWindowEnd == _this.nudgeWindowEnd));
}


@override
int get hashCode {
  final _this = this as PushGlobalConfig;
  return Object.hash(runtimeType,_this.killSwitch,_this.dailyCap,_this.engagementDailyCap,_this.maxPerMinute,_this.defaultQuietStart,_this.defaultQuietEnd,_this.defaultTimezone,_this.nudgeWindowStart,_this.nudgeWindowEnd);
}

@override
String toString() {
  final _this = this as PushGlobalConfig;
  return 'PushGlobalConfig(killSwitch: ${_this.killSwitch}, dailyCap: ${_this.dailyCap}, engagementDailyCap: ${_this.engagementDailyCap}, maxPerMinute: ${_this.maxPerMinute}, defaultQuietStart: ${_this.defaultQuietStart}, defaultQuietEnd: ${_this.defaultQuietEnd}, defaultTimezone: ${_this.defaultTimezone}, nudgeWindowStart: ${_this.nudgeWindowStart}, nudgeWindowEnd: ${_this.nudgeWindowEnd})';
}


}

/// @nodoc
abstract mixin class $PushGlobalConfigCopyWith<$Res>  {
  factory $PushGlobalConfigCopyWith(PushGlobalConfig value, $Res Function(PushGlobalConfig) _then) = _$PushGlobalConfigCopyWithImpl;
@useResult
$Res call({
 bool killSwitch, int dailyCap, int engagementDailyCap, int maxPerMinute, int defaultQuietStart, int defaultQuietEnd, String defaultTimezone, int nudgeWindowStart, int nudgeWindowEnd
});




}
/// @nodoc
class _$PushGlobalConfigCopyWithImpl<$Res>
    implements $PushGlobalConfigCopyWith<$Res> {
  _$PushGlobalConfigCopyWithImpl(this._self, this._then);

  final PushGlobalConfig _self;
  final $Res Function(PushGlobalConfig) _then;

/// Create a copy of PushGlobalConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? killSwitch = null,Object? dailyCap = null,Object? engagementDailyCap = null,Object? maxPerMinute = null,Object? defaultQuietStart = null,Object? defaultQuietEnd = null,Object? defaultTimezone = null,Object? nudgeWindowStart = null,Object? nudgeWindowEnd = null,}) {
  return _then(PushGlobalConfig(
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


/// Adds pattern-matching-related methods to [PushGlobalConfig].
extension PushGlobalConfigPatterns on PushGlobalConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushGlobalConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushGlobalConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushGlobalConfig value)  $default,){
final _that = this;
switch (_that) {
case _PushGlobalConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushGlobalConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PushGlobalConfig() when $default != null:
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
case _PushGlobalConfig() when $default != null:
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
case _PushGlobalConfig():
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
case _PushGlobalConfig() when $default != null:
return $default(_that.killSwitch,_that.dailyCap,_that.engagementDailyCap,_that.maxPerMinute,_that.defaultQuietStart,_that.defaultQuietEnd,_that.defaultTimezone,_that.nudgeWindowStart,_that.nudgeWindowEnd);case _:
  return null;

}
}

}

/// @nodoc


class _PushGlobalConfig implements PushGlobalConfig {
  const _PushGlobalConfig({required this.killSwitch, required this.dailyCap, required this.engagementDailyCap, required this.maxPerMinute, required this.defaultQuietStart, required this.defaultQuietEnd, required this.defaultTimezone, required this.nudgeWindowStart, required this.nudgeWindowEnd});
  

@override final  bool killSwitch;
@override final  int dailyCap;
@override final  int engagementDailyCap;
@override final  int maxPerMinute;
@override final  int defaultQuietStart;
@override final  int defaultQuietEnd;
@override final  String defaultTimezone;
@override final  int nudgeWindowStart;
@override final  int nudgeWindowEnd;

/// Create a copy of PushGlobalConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushGlobalConfigCopyWith<_PushGlobalConfig> get copyWith => __$PushGlobalConfigCopyWithImpl<_PushGlobalConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushGlobalConfig&&(identical(other.killSwitch, killSwitch) || other.killSwitch == killSwitch)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap)&&(identical(other.engagementDailyCap, engagementDailyCap) || other.engagementDailyCap == engagementDailyCap)&&(identical(other.maxPerMinute, maxPerMinute) || other.maxPerMinute == maxPerMinute)&&(identical(other.defaultQuietStart, defaultQuietStart) || other.defaultQuietStart == defaultQuietStart)&&(identical(other.defaultQuietEnd, defaultQuietEnd) || other.defaultQuietEnd == defaultQuietEnd)&&(identical(other.defaultTimezone, defaultTimezone) || other.defaultTimezone == defaultTimezone)&&(identical(other.nudgeWindowStart, nudgeWindowStart) || other.nudgeWindowStart == nudgeWindowStart)&&(identical(other.nudgeWindowEnd, nudgeWindowEnd) || other.nudgeWindowEnd == nudgeWindowEnd));
}


@override
int get hashCode {
    return Object.hash(runtimeType,killSwitch,dailyCap,engagementDailyCap,maxPerMinute,defaultQuietStart,defaultQuietEnd,defaultTimezone,nudgeWindowStart,nudgeWindowEnd);
}

@override
String toString() {
    return 'PushGlobalConfig(killSwitch: $killSwitch, dailyCap: $dailyCap, engagementDailyCap: $engagementDailyCap, maxPerMinute: $maxPerMinute, defaultQuietStart: $defaultQuietStart, defaultQuietEnd: $defaultQuietEnd, defaultTimezone: $defaultTimezone, nudgeWindowStart: $nudgeWindowStart, nudgeWindowEnd: $nudgeWindowEnd)';
}


}

/// @nodoc
abstract mixin class _$PushGlobalConfigCopyWith<$Res> implements $PushGlobalConfigCopyWith<$Res> {
  factory _$PushGlobalConfigCopyWith(_PushGlobalConfig value, $Res Function(_PushGlobalConfig) _then) = __$PushGlobalConfigCopyWithImpl;
@override @useResult
$Res call({
 bool killSwitch, int dailyCap, int engagementDailyCap, int maxPerMinute, int defaultQuietStart, int defaultQuietEnd, String defaultTimezone, int nudgeWindowStart, int nudgeWindowEnd
});




}
/// @nodoc
class __$PushGlobalConfigCopyWithImpl<$Res>
    implements _$PushGlobalConfigCopyWith<$Res> {
  __$PushGlobalConfigCopyWithImpl(this._self, this._then);

  final _PushGlobalConfig _self;
  final $Res Function(_PushGlobalConfig) _then;

/// Create a copy of PushGlobalConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? killSwitch = null,Object? dailyCap = null,Object? engagementDailyCap = null,Object? maxPerMinute = null,Object? defaultQuietStart = null,Object? defaultQuietEnd = null,Object? defaultTimezone = null,Object? nudgeWindowStart = null,Object? nudgeWindowEnd = null,}) {
  return _then(_PushGlobalConfig(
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
mixin _$PushRuleConfig {

 String get key; bool get enabled; int get weight; bool get urgent;
/// Create a copy of PushRuleConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushRuleConfigCopyWith<PushRuleConfig> get copyWith => _$PushRuleConfigCopyWithImpl<PushRuleConfig>(this as PushRuleConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushRuleConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushRuleConfig&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.urgent, _this.urgent) || other.urgent == _this.urgent));
}


@override
int get hashCode {
  final _this = this as PushRuleConfig;
  return Object.hash(runtimeType,_this.key,_this.enabled,_this.weight,_this.urgent);
}

@override
String toString() {
  final _this = this as PushRuleConfig;
  return 'PushRuleConfig(key: ${_this.key}, enabled: ${_this.enabled}, weight: ${_this.weight}, urgent: ${_this.urgent})';
}


}

/// @nodoc
abstract mixin class $PushRuleConfigCopyWith<$Res>  {
  factory $PushRuleConfigCopyWith(PushRuleConfig value, $Res Function(PushRuleConfig) _then) = _$PushRuleConfigCopyWithImpl;
@useResult
$Res call({
 String key, bool enabled, int weight, bool urgent
});




}
/// @nodoc
class _$PushRuleConfigCopyWithImpl<$Res>
    implements $PushRuleConfigCopyWith<$Res> {
  _$PushRuleConfigCopyWithImpl(this._self, this._then);

  final PushRuleConfig _self;
  final $Res Function(PushRuleConfig) _then;

/// Create a copy of PushRuleConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? enabled = null,Object? weight = null,Object? urgent = null,}) {
  return _then(PushRuleConfig(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,urgent: null == urgent ? _self.urgent : urgent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PushRuleConfig].
extension PushRuleConfigPatterns on PushRuleConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushRuleConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushRuleConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushRuleConfig value)  $default,){
final _that = this;
switch (_that) {
case _PushRuleConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushRuleConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PushRuleConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  bool enabled,  int weight,  bool urgent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushRuleConfig() when $default != null:
return $default(_that.key,_that.enabled,_that.weight,_that.urgent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  bool enabled,  int weight,  bool urgent)  $default,) {final _that = this;
switch (_that) {
case _PushRuleConfig():
return $default(_that.key,_that.enabled,_that.weight,_that.urgent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  bool enabled,  int weight,  bool urgent)?  $default,) {final _that = this;
switch (_that) {
case _PushRuleConfig() when $default != null:
return $default(_that.key,_that.enabled,_that.weight,_that.urgent);case _:
  return null;

}
}

}

/// @nodoc


class _PushRuleConfig implements PushRuleConfig {
  const _PushRuleConfig({required this.key, required this.enabled, required this.weight, required this.urgent});
  

@override final  String key;
@override final  bool enabled;
@override final  int weight;
@override final  bool urgent;

/// Create a copy of PushRuleConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushRuleConfigCopyWith<_PushRuleConfig> get copyWith => __$PushRuleConfigCopyWithImpl<_PushRuleConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushRuleConfig&&(identical(other.key, key) || other.key == key)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.urgent, urgent) || other.urgent == urgent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,enabled,weight,urgent);
}

@override
String toString() {
    return 'PushRuleConfig(key: $key, enabled: $enabled, weight: $weight, urgent: $urgent)';
}


}

/// @nodoc
abstract mixin class _$PushRuleConfigCopyWith<$Res> implements $PushRuleConfigCopyWith<$Res> {
  factory _$PushRuleConfigCopyWith(_PushRuleConfig value, $Res Function(_PushRuleConfig) _then) = __$PushRuleConfigCopyWithImpl;
@override @useResult
$Res call({
 String key, bool enabled, int weight, bool urgent
});




}
/// @nodoc
class __$PushRuleConfigCopyWithImpl<$Res>
    implements _$PushRuleConfigCopyWith<$Res> {
  __$PushRuleConfigCopyWithImpl(this._self, this._then);

  final _PushRuleConfig _self;
  final $Res Function(_PushRuleConfig) _then;

/// Create a copy of PushRuleConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? enabled = null,Object? weight = null,Object? urgent = null,}) {
  return _then(_PushRuleConfig(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,urgent: null == urgent ? _self.urgent : urgent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PushAdminConfig {

 bool get configured; PushGlobalConfig get global; List<PushRuleConfig> get rules; Map<String, bool> get types;
/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushAdminConfigCopyWith<PushAdminConfig> get copyWith => _$PushAdminConfigCopyWithImpl<PushAdminConfig>(this as PushAdminConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushAdminConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushAdminConfig&&(identical(other.configured, _this.configured) || other.configured == _this.configured)&&(identical(other.global, _this.global) || other.global == _this.global)&&const DeepCollectionEquality().equals(other.rules, _this.rules)&&const DeepCollectionEquality().equals(other.types, _this.types));
}


@override
int get hashCode {
  final _this = this as PushAdminConfig;
  return Object.hash(runtimeType,_this.configured,_this.global,const DeepCollectionEquality().hash(_this.rules),const DeepCollectionEquality().hash(_this.types));
}

@override
String toString() {
  final _this = this as PushAdminConfig;
  return 'PushAdminConfig(configured: ${_this.configured}, global: ${_this.global}, rules: ${_this.rules}, types: ${_this.types})';
}


}

/// @nodoc
abstract mixin class $PushAdminConfigCopyWith<$Res>  {
  factory $PushAdminConfigCopyWith(PushAdminConfig value, $Res Function(PushAdminConfig) _then) = _$PushAdminConfigCopyWithImpl;
@useResult
$Res call({
 bool configured, PushGlobalConfig global, List<PushRuleConfig> rules, Map<String, bool> types
});


$PushGlobalConfigCopyWith<$Res> get global;

}
/// @nodoc
class _$PushAdminConfigCopyWithImpl<$Res>
    implements $PushAdminConfigCopyWith<$Res> {
  _$PushAdminConfigCopyWithImpl(this._self, this._then);

  final PushAdminConfig _self;
  final $Res Function(PushAdminConfig) _then;

/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? configured = null,Object? global = null,Object? rules = null,Object? types = null,}) {
  return _then(PushAdminConfig(
configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,global: null == global ? _self.global : global // ignore: cast_nullable_to_non_nullable
as PushGlobalConfig,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<PushRuleConfig>,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}
/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushGlobalConfigCopyWith<$Res> get global {
  
  return $PushGlobalConfigCopyWith<$Res>(_self.global, (value) {
    return _then(_self.copyWith(global: value));
  });
}
}


/// Adds pattern-matching-related methods to [PushAdminConfig].
extension PushAdminConfigPatterns on PushAdminConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushAdminConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushAdminConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushAdminConfig value)  $default,){
final _that = this;
switch (_that) {
case _PushAdminConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushAdminConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PushAdminConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool configured,  PushGlobalConfig global,  List<PushRuleConfig> rules,  Map<String, bool> types)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushAdminConfig() when $default != null:
return $default(_that.configured,_that.global,_that.rules,_that.types);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool configured,  PushGlobalConfig global,  List<PushRuleConfig> rules,  Map<String, bool> types)  $default,) {final _that = this;
switch (_that) {
case _PushAdminConfig():
return $default(_that.configured,_that.global,_that.rules,_that.types);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool configured,  PushGlobalConfig global,  List<PushRuleConfig> rules,  Map<String, bool> types)?  $default,) {final _that = this;
switch (_that) {
case _PushAdminConfig() when $default != null:
return $default(_that.configured,_that.global,_that.rules,_that.types);case _:
  return null;

}
}

}

/// @nodoc


class _PushAdminConfig implements PushAdminConfig {
  const _PushAdminConfig({required this.configured, required this.global, required  List<PushRuleConfig> rules, required  Map<String, bool> types}): _rules = rules,_types = types;
  

@override final  bool configured;
@override final  PushGlobalConfig global;
 final  List<PushRuleConfig> _rules;
@override List<PushRuleConfig> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

 final  Map<String, bool> _types;
@override Map<String, bool> get types {
  if (_types is EqualUnmodifiableMapView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_types);
}


/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushAdminConfigCopyWith<_PushAdminConfig> get copyWith => __$PushAdminConfigCopyWithImpl<_PushAdminConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushAdminConfig&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.global, global) || other.global == global)&&const DeepCollectionEquality().equals(other.rules, _rules)&&const DeepCollectionEquality().equals(other.types, _types));
}


@override
int get hashCode {
    return Object.hash(runtimeType,configured,global,const DeepCollectionEquality().hash(_rules),const DeepCollectionEquality().hash(_types));
}

@override
String toString() {
    return 'PushAdminConfig(configured: $configured, global: $global, rules: $rules, types: $types)';
}


}

/// @nodoc
abstract mixin class _$PushAdminConfigCopyWith<$Res> implements $PushAdminConfigCopyWith<$Res> {
  factory _$PushAdminConfigCopyWith(_PushAdminConfig value, $Res Function(_PushAdminConfig) _then) = __$PushAdminConfigCopyWithImpl;
@override @useResult
$Res call({
 bool configured, PushGlobalConfig global, List<PushRuleConfig> rules, Map<String, bool> types
});


@override $PushGlobalConfigCopyWith<$Res> get global;

}
/// @nodoc
class __$PushAdminConfigCopyWithImpl<$Res>
    implements _$PushAdminConfigCopyWith<$Res> {
  __$PushAdminConfigCopyWithImpl(this._self, this._then);

  final _PushAdminConfig _self;
  final $Res Function(_PushAdminConfig) _then;

/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? configured = null,Object? global = null,Object? rules = null,Object? types = null,}) {
  return _then(_PushAdminConfig(
configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,global: null == global ? _self.global : global // ignore: cast_nullable_to_non_nullable
as PushGlobalConfig,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<PushRuleConfig>,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}

/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PushGlobalConfigCopyWith<$Res> get global {
  
  return $PushGlobalConfigCopyWith<$Res>(_self.global, (value) {
    return _then(_self.copyWith(global: value));
  });
}
}

/// @nodoc
mixin _$PushStatsRow {

 String get source; String get kind; String get status; int get count; int get opened;
/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsRowCopyWith<PushStatsRow> get copyWith => _$PushStatsRowCopyWithImpl<PushStatsRow>(this as PushStatsRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushStatsRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStatsRow&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.opened, _this.opened) || other.opened == _this.opened));
}


@override
int get hashCode {
  final _this = this as PushStatsRow;
  return Object.hash(runtimeType,_this.source,_this.kind,_this.status,_this.count,_this.opened);
}

@override
String toString() {
  final _this = this as PushStatsRow;
  return 'PushStatsRow(source: ${_this.source}, kind: ${_this.kind}, status: ${_this.status}, count: ${_this.count}, opened: ${_this.opened})';
}


}

/// @nodoc
abstract mixin class $PushStatsRowCopyWith<$Res>  {
  factory $PushStatsRowCopyWith(PushStatsRow value, $Res Function(PushStatsRow) _then) = _$PushStatsRowCopyWithImpl;
@useResult
$Res call({
 String source, String kind, String status, int count, int opened
});




}
/// @nodoc
class _$PushStatsRowCopyWithImpl<$Res>
    implements $PushStatsRowCopyWith<$Res> {
  _$PushStatsRowCopyWithImpl(this._self, this._then);

  final PushStatsRow _self;
  final $Res Function(PushStatsRow) _then;

/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? count = null,Object? opened = null,}) {
  return _then(PushStatsRow(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStatsRow].
extension PushStatsRowPatterns on PushStatsRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStatsRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStatsRow value)  $default,){
final _that = this;
switch (_that) {
case _PushStatsRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStatsRow value)?  $default,){
final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int count,  int opened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.count,_that.opened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int count,  int opened)  $default,) {final _that = this;
switch (_that) {
case _PushStatsRow():
return $default(_that.source,_that.kind,_that.status,_that.count,_that.opened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String kind,  String status,  int count,  int opened)?  $default,) {final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.count,_that.opened);case _:
  return null;

}
}

}

/// @nodoc


class _PushStatsRow implements PushStatsRow {
  const _PushStatsRow({required this.source, required this.kind, required this.status, required this.count, required this.opened});
  

@override final  String source;
@override final  String kind;
@override final  String status;
@override final  int count;
@override final  int opened;

/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsRowCopyWith<_PushStatsRow> get copyWith => __$PushStatsRowCopyWithImpl<_PushStatsRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStatsRow&&(identical(other.source, source) || other.source == source)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.count, count) || other.count == count)&&(identical(other.opened, opened) || other.opened == opened));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,kind,status,count,opened);
}

@override
String toString() {
    return 'PushStatsRow(source: $source, kind: $kind, status: $status, count: $count, opened: $opened)';
}


}

/// @nodoc
abstract mixin class _$PushStatsRowCopyWith<$Res> implements $PushStatsRowCopyWith<$Res> {
  factory _$PushStatsRowCopyWith(_PushStatsRow value, $Res Function(_PushStatsRow) _then) = __$PushStatsRowCopyWithImpl;
@override @useResult
$Res call({
 String source, String kind, String status, int count, int opened
});




}
/// @nodoc
class __$PushStatsRowCopyWithImpl<$Res>
    implements _$PushStatsRowCopyWith<$Res> {
  __$PushStatsRowCopyWithImpl(this._self, this._then);

  final _PushStatsRow _self;
  final $Res Function(_PushStatsRow) _then;

/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? count = null,Object? opened = null,}) {
  return _then(_PushStatsRow(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PushStatsLine {

 String get source; String get kind; int get sent; int get opened; int get failed; Map<String, int> get skipped;
/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsLineCopyWith<PushStatsLine> get copyWith => _$PushStatsLineCopyWithImpl<PushStatsLine>(this as PushStatsLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushStatsLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStatsLine&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.opened, _this.opened) || other.opened == _this.opened)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&const DeepCollectionEquality().equals(other.skipped, _this.skipped));
}


@override
int get hashCode {
  final _this = this as PushStatsLine;
  return Object.hash(runtimeType,_this.source,_this.kind,_this.sent,_this.opened,_this.failed,const DeepCollectionEquality().hash(_this.skipped));
}

@override
String toString() {
  final _this = this as PushStatsLine;
  return 'PushStatsLine(source: ${_this.source}, kind: ${_this.kind}, sent: ${_this.sent}, opened: ${_this.opened}, failed: ${_this.failed}, skipped: ${_this.skipped})';
}


}

/// @nodoc
abstract mixin class $PushStatsLineCopyWith<$Res>  {
  factory $PushStatsLineCopyWith(PushStatsLine value, $Res Function(PushStatsLine) _then) = _$PushStatsLineCopyWithImpl;
@useResult
$Res call({
 String source, String kind, int sent, int opened, int failed, Map<String, int> skipped
});




}
/// @nodoc
class _$PushStatsLineCopyWithImpl<$Res>
    implements $PushStatsLineCopyWith<$Res> {
  _$PushStatsLineCopyWithImpl(this._self, this._then);

  final PushStatsLine _self;
  final $Res Function(PushStatsLine) _then;

/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? kind = null,Object? sent = null,Object? opened = null,Object? failed = null,Object? skipped = null,}) {
  return _then(PushStatsLine(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStatsLine].
extension PushStatsLinePatterns on PushStatsLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStatsLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStatsLine value)  $default,){
final _that = this;
switch (_that) {
case _PushStatsLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStatsLine value)?  $default,){
final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String kind,  int sent,  int opened,  int failed,  Map<String, int> skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
return $default(_that.source,_that.kind,_that.sent,_that.opened,_that.failed,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String kind,  int sent,  int opened,  int failed,  Map<String, int> skipped)  $default,) {final _that = this;
switch (_that) {
case _PushStatsLine():
return $default(_that.source,_that.kind,_that.sent,_that.opened,_that.failed,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String kind,  int sent,  int opened,  int failed,  Map<String, int> skipped)?  $default,) {final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
return $default(_that.source,_that.kind,_that.sent,_that.opened,_that.failed,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc


class _PushStatsLine implements PushStatsLine {
  const _PushStatsLine({required this.source, required this.kind, required this.sent, required this.opened, required this.failed, required  Map<String, int> skipped}): _skipped = skipped;
  

@override final  String source;
@override final  String kind;
@override final  int sent;
@override final  int opened;
@override final  int failed;
 final  Map<String, int> _skipped;
@override Map<String, int> get skipped {
  if (_skipped is EqualUnmodifiableMapView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skipped);
}


/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsLineCopyWith<_PushStatsLine> get copyWith => __$PushStatsLineCopyWithImpl<_PushStatsLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStatsLine&&(identical(other.source, source) || other.source == source)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.opened, opened) || other.opened == opened)&&(identical(other.failed, failed) || other.failed == failed)&&const DeepCollectionEquality().equals(other.skipped, _skipped));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,kind,sent,opened,failed,const DeepCollectionEquality().hash(_skipped));
}

@override
String toString() {
    return 'PushStatsLine(source: $source, kind: $kind, sent: $sent, opened: $opened, failed: $failed, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$PushStatsLineCopyWith<$Res> implements $PushStatsLineCopyWith<$Res> {
  factory _$PushStatsLineCopyWith(_PushStatsLine value, $Res Function(_PushStatsLine) _then) = __$PushStatsLineCopyWithImpl;
@override @useResult
$Res call({
 String source, String kind, int sent, int opened, int failed, Map<String, int> skipped
});




}
/// @nodoc
class __$PushStatsLineCopyWithImpl<$Res>
    implements _$PushStatsLineCopyWith<$Res> {
  __$PushStatsLineCopyWithImpl(this._self, this._then);

  final _PushStatsLine _self;
  final $Res Function(_PushStatsLine) _then;

/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? kind = null,Object? sent = null,Object? opened = null,Object? failed = null,Object? skipped = null,}) {
  return _then(_PushStatsLine(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

/// @nodoc
mixin _$PushStats {

 int get days; int get devices; int get users; List<PushStatsRow> get rows;
/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsCopyWith<PushStats> get copyWith => _$PushStatsCopyWithImpl<PushStats>(this as PushStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStats&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.devices, _this.devices) || other.devices == _this.devices)&&(identical(other.users, _this.users) || other.users == _this.users)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}


@override
int get hashCode {
  final _this = this as PushStats;
  return Object.hash(runtimeType,_this.days,_this.devices,_this.users,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as PushStats;
  return 'PushStats(days: ${_this.days}, devices: ${_this.devices}, users: ${_this.users}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $PushStatsCopyWith<$Res>  {
  factory $PushStatsCopyWith(PushStats value, $Res Function(PushStats) _then) = _$PushStatsCopyWithImpl;
@useResult
$Res call({
 int days, int devices, int users, List<PushStatsRow> rows
});




}
/// @nodoc
class _$PushStatsCopyWithImpl<$Res>
    implements $PushStatsCopyWith<$Res> {
  _$PushStatsCopyWithImpl(this._self, this._then);

  final PushStats _self;
  final $Res Function(PushStats) _then;

/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? devices = null,Object? users = null,Object? rows = null,}) {
  return _then(PushStats(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<PushStatsRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStats].
extension PushStatsPatterns on PushStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStats value)  $default,){
final _that = this;
switch (_that) {
case _PushStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStats value)?  $default,){
final _that = this;
switch (_that) {
case _PushStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int days,  int devices,  int users,  List<PushStatsRow> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStats() when $default != null:
return $default(_that.days,_that.devices,_that.users,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int days,  int devices,  int users,  List<PushStatsRow> rows)  $default,) {final _that = this;
switch (_that) {
case _PushStats():
return $default(_that.days,_that.devices,_that.users,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int days,  int devices,  int users,  List<PushStatsRow> rows)?  $default,) {final _that = this;
switch (_that) {
case _PushStats() when $default != null:
return $default(_that.days,_that.devices,_that.users,_that.rows);case _:
  return null;

}
}

}

/// @nodoc


class _PushStats extends PushStats {
  const _PushStats({required this.days, required this.devices, required this.users, required  List<PushStatsRow> rows}): _rows = rows,super._();
  

@override final  int days;
@override final  int devices;
@override final  int users;
 final  List<PushStatsRow> _rows;
@override List<PushStatsRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsCopyWith<_PushStats> get copyWith => __$PushStatsCopyWithImpl<_PushStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStats&&(identical(other.days, days) || other.days == days)&&(identical(other.devices, devices) || other.devices == devices)&&(identical(other.users, users) || other.users == users)&&const DeepCollectionEquality().equals(other.rows, _rows));
}


@override
int get hashCode {
    return Object.hash(runtimeType,days,devices,users,const DeepCollectionEquality().hash(_rows));
}

@override
String toString() {
    return 'PushStats(days: $days, devices: $devices, users: $users, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$PushStatsCopyWith<$Res> implements $PushStatsCopyWith<$Res> {
  factory _$PushStatsCopyWith(_PushStats value, $Res Function(_PushStats) _then) = __$PushStatsCopyWithImpl;
@override @useResult
$Res call({
 int days, int devices, int users, List<PushStatsRow> rows
});




}
/// @nodoc
class __$PushStatsCopyWithImpl<$Res>
    implements _$PushStatsCopyWith<$Res> {
  __$PushStatsCopyWithImpl(this._self, this._then);

  final _PushStats _self;
  final $Res Function(_PushStats) _then;

/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? devices = null,Object? users = null,Object? rows = null,}) {
  return _then(_PushStats(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<PushStatsRow>,
  ));
}


}

// dart format on
