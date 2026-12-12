// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_voucher_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KarmaVoucherDto {

 String get id; String get code; String get user; String get muid; String get task; String get hashtag; int get karma; String get month; bool get claimed; String? get week; String? get event; String? get description; String? get createdBy; String? get createdAt;
/// Create a copy of KarmaVoucherDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaVoucherDtoCopyWith<KarmaVoucherDto> get copyWith => _$KarmaVoucherDtoCopyWithImpl<KarmaVoucherDto>(this as KarmaVoucherDto, _$identity);

  /// Serializes this KarmaVoucherDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KarmaVoucherDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaVoucherDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.task, _this.task) || other.task == _this.task)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.claimed, _this.claimed) || other.claimed == _this.claimed)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KarmaVoucherDto;
  return Object.hash(runtimeType,_this.id,_this.code,_this.user,_this.muid,_this.task,_this.hashtag,_this.karma,_this.month,_this.claimed,_this.week,_this.event,_this.description,_this.createdBy,_this.createdAt);
}

@override
String toString() {
  final _this = this as KarmaVoucherDto;
  return 'KarmaVoucherDto(id: ${_this.id}, code: ${_this.code}, user: ${_this.user}, muid: ${_this.muid}, task: ${_this.task}, hashtag: ${_this.hashtag}, karma: ${_this.karma}, month: ${_this.month}, claimed: ${_this.claimed}, week: ${_this.week}, event: ${_this.event}, description: ${_this.description}, createdBy: ${_this.createdBy}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $KarmaVoucherDtoCopyWith<$Res>  {
  factory $KarmaVoucherDtoCopyWith(KarmaVoucherDto value, $Res Function(KarmaVoucherDto) _then) = _$KarmaVoucherDtoCopyWithImpl;
@useResult
$Res call({
 String id, String code, String user, String muid, String task, String hashtag, int karma, String month, bool claimed, String? week, String? event, String? description, String? createdBy, String? createdAt
});




}
/// @nodoc
class _$KarmaVoucherDtoCopyWithImpl<$Res>
    implements $KarmaVoucherDtoCopyWith<$Res> {
  _$KarmaVoucherDtoCopyWithImpl(this._self, this._then);

  final KarmaVoucherDto _self;
  final $Res Function(KarmaVoucherDto) _then;

/// Create a copy of KarmaVoucherDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? user = null,Object? muid = null,Object? task = null,Object? hashtag = null,Object? karma = null,Object? month = null,Object? claimed = null,Object? week = freezed,Object? event = freezed,Object? description = freezed,Object? createdBy = freezed,Object? createdAt = freezed,}) {
  return _then(KarmaVoucherDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,claimed: null == claimed ? _self.claimed : claimed // ignore: cast_nullable_to_non_nullable
as bool,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KarmaVoucherDto].
extension KarmaVoucherDtoPatterns on KarmaVoucherDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaVoucherDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaVoucherDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaVoucherDto value)  $default,){
final _that = this;
switch (_that) {
case _KarmaVoucherDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaVoucherDto value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaVoucherDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String user,  String muid,  String task,  String hashtag,  int karma,  String month,  bool claimed,  String? week,  String? event,  String? description,  String? createdBy,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KarmaVoucherDto() when $default != null:
return $default(_that.id,_that.code,_that.user,_that.muid,_that.task,_that.hashtag,_that.karma,_that.month,_that.claimed,_that.week,_that.event,_that.description,_that.createdBy,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String user,  String muid,  String task,  String hashtag,  int karma,  String month,  bool claimed,  String? week,  String? event,  String? description,  String? createdBy,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _KarmaVoucherDto():
return $default(_that.id,_that.code,_that.user,_that.muid,_that.task,_that.hashtag,_that.karma,_that.month,_that.claimed,_that.week,_that.event,_that.description,_that.createdBy,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String user,  String muid,  String task,  String hashtag,  int karma,  String month,  bool claimed,  String? week,  String? event,  String? description,  String? createdBy,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _KarmaVoucherDto() when $default != null:
return $default(_that.id,_that.code,_that.user,_that.muid,_that.task,_that.hashtag,_that.karma,_that.month,_that.claimed,_that.week,_that.event,_that.description,_that.createdBy,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KarmaVoucherDto extends KarmaVoucherDto {
  const _KarmaVoucherDto({required this.id, this.code = '', this.user = '', this.muid = '', this.task = '', this.hashtag = '', this.karma = 0, this.month = '', this.claimed = false, this.week, this.event, this.description, this.createdBy, this.createdAt}): super._();
  factory _KarmaVoucherDto.fromJson(Map<String, dynamic> json) => _$KarmaVoucherDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String code;
@override@JsonKey() final  String user;
@override@JsonKey() final  String muid;
@override@JsonKey() final  String task;
@override@JsonKey() final  String hashtag;
@override@JsonKey() final  int karma;
@override@JsonKey() final  String month;
@override@JsonKey() final  bool claimed;
@override final  String? week;
@override final  String? event;
@override final  String? description;
@override final  String? createdBy;
@override final  String? createdAt;

/// Create a copy of KarmaVoucherDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaVoucherDtoCopyWith<_KarmaVoucherDto> get copyWith => __$KarmaVoucherDtoCopyWithImpl<_KarmaVoucherDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KarmaVoucherDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaVoucherDto&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.user, user) || other.user == user)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.task, task) || other.task == task)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.month, month) || other.month == month)&&(identical(other.claimed, claimed) || other.claimed == claimed)&&(identical(other.week, week) || other.week == week)&&(identical(other.event, event) || other.event == event)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,user,muid,task,hashtag,karma,month,claimed,week,event,description,createdBy,createdAt);
}

@override
String toString() {
    return 'KarmaVoucherDto(id: $id, code: $code, user: $user, muid: $muid, task: $task, hashtag: $hashtag, karma: $karma, month: $month, claimed: $claimed, week: $week, event: $event, description: $description, createdBy: $createdBy, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$KarmaVoucherDtoCopyWith<$Res> implements $KarmaVoucherDtoCopyWith<$Res> {
  factory _$KarmaVoucherDtoCopyWith(_KarmaVoucherDto value, $Res Function(_KarmaVoucherDto) _then) = __$KarmaVoucherDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String user, String muid, String task, String hashtag, int karma, String month, bool claimed, String? week, String? event, String? description, String? createdBy, String? createdAt
});




}
/// @nodoc
class __$KarmaVoucherDtoCopyWithImpl<$Res>
    implements _$KarmaVoucherDtoCopyWith<$Res> {
  __$KarmaVoucherDtoCopyWithImpl(this._self, this._then);

  final _KarmaVoucherDto _self;
  final $Res Function(_KarmaVoucherDto) _then;

/// Create a copy of KarmaVoucherDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? user = null,Object? muid = null,Object? task = null,Object? hashtag = null,Object? karma = null,Object? month = null,Object? claimed = null,Object? week = freezed,Object? event = freezed,Object? description = freezed,Object? createdBy = freezed,Object? createdAt = freezed,}) {
  return _then(_KarmaVoucherDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,claimed: null == claimed ? _self.claimed : claimed // ignore: cast_nullable_to_non_nullable
as bool,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
