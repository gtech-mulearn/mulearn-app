// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_voucher.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KarmaVoucher {

 String get id; String get code; String get memberName; String get muid; String get taskTitle; String get hashtag; int get karma; String get month; bool get claimed;/// `W1`–`W5`; missing on some imported vouchers.
 String? get week;/// Set on vouchers imported from a spreadsheet for an event.
 String? get event; String? get description; String? get issuedBy; DateTime? get issuedAt;
/// Create a copy of KarmaVoucher
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaVoucherCopyWith<KarmaVoucher> get copyWith => _$KarmaVoucherCopyWithImpl<KarmaVoucher>(this as KarmaVoucher, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KarmaVoucher;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaVoucher&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.memberName, _this.memberName) || other.memberName == _this.memberName)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.taskTitle, _this.taskTitle) || other.taskTitle == _this.taskTitle)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.claimed, _this.claimed) || other.claimed == _this.claimed)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.issuedBy, _this.issuedBy) || other.issuedBy == _this.issuedBy)&&(identical(other.issuedAt, _this.issuedAt) || other.issuedAt == _this.issuedAt));
}


@override
int get hashCode {
  final _this = this as KarmaVoucher;
  return Object.hash(runtimeType,_this.id,_this.code,_this.memberName,_this.muid,_this.taskTitle,_this.hashtag,_this.karma,_this.month,_this.claimed,_this.week,_this.event,_this.description,_this.issuedBy,_this.issuedAt);
}

@override
String toString() {
  final _this = this as KarmaVoucher;
  return 'KarmaVoucher(id: ${_this.id}, code: ${_this.code}, memberName: ${_this.memberName}, muid: ${_this.muid}, taskTitle: ${_this.taskTitle}, hashtag: ${_this.hashtag}, karma: ${_this.karma}, month: ${_this.month}, claimed: ${_this.claimed}, week: ${_this.week}, event: ${_this.event}, description: ${_this.description}, issuedBy: ${_this.issuedBy}, issuedAt: ${_this.issuedAt})';
}


}

/// @nodoc
abstract mixin class $KarmaVoucherCopyWith<$Res>  {
  factory $KarmaVoucherCopyWith(KarmaVoucher value, $Res Function(KarmaVoucher) _then) = _$KarmaVoucherCopyWithImpl;
@useResult
$Res call({
 String id, String code, String memberName, String muid, String taskTitle, String hashtag, int karma, String month, bool claimed, String? week, String? event, String? description, String? issuedBy, DateTime? issuedAt
});




}
/// @nodoc
class _$KarmaVoucherCopyWithImpl<$Res>
    implements $KarmaVoucherCopyWith<$Res> {
  _$KarmaVoucherCopyWithImpl(this._self, this._then);

  final KarmaVoucher _self;
  final $Res Function(KarmaVoucher) _then;

/// Create a copy of KarmaVoucher
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? memberName = null,Object? muid = null,Object? taskTitle = null,Object? hashtag = null,Object? karma = null,Object? month = null,Object? claimed = null,Object? week = freezed,Object? event = freezed,Object? description = freezed,Object? issuedBy = freezed,Object? issuedAt = freezed,}) {
  return _then(KarmaVoucher(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,taskTitle: null == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,claimed: null == claimed ? _self.claimed : claimed // ignore: cast_nullable_to_non_nullable
as bool,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [KarmaVoucher].
extension KarmaVoucherPatterns on KarmaVoucher {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaVoucher value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaVoucher() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaVoucher value)  $default,){
final _that = this;
switch (_that) {
case _KarmaVoucher():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaVoucher value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaVoucher() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String memberName,  String muid,  String taskTitle,  String hashtag,  int karma,  String month,  bool claimed,  String? week,  String? event,  String? description,  String? issuedBy,  DateTime? issuedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KarmaVoucher() when $default != null:
return $default(_that.id,_that.code,_that.memberName,_that.muid,_that.taskTitle,_that.hashtag,_that.karma,_that.month,_that.claimed,_that.week,_that.event,_that.description,_that.issuedBy,_that.issuedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String memberName,  String muid,  String taskTitle,  String hashtag,  int karma,  String month,  bool claimed,  String? week,  String? event,  String? description,  String? issuedBy,  DateTime? issuedAt)  $default,) {final _that = this;
switch (_that) {
case _KarmaVoucher():
return $default(_that.id,_that.code,_that.memberName,_that.muid,_that.taskTitle,_that.hashtag,_that.karma,_that.month,_that.claimed,_that.week,_that.event,_that.description,_that.issuedBy,_that.issuedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String memberName,  String muid,  String taskTitle,  String hashtag,  int karma,  String month,  bool claimed,  String? week,  String? event,  String? description,  String? issuedBy,  DateTime? issuedAt)?  $default,) {final _that = this;
switch (_that) {
case _KarmaVoucher() when $default != null:
return $default(_that.id,_that.code,_that.memberName,_that.muid,_that.taskTitle,_that.hashtag,_that.karma,_that.month,_that.claimed,_that.week,_that.event,_that.description,_that.issuedBy,_that.issuedAt);case _:
  return null;

}
}

}

/// @nodoc


class _KarmaVoucher implements KarmaVoucher {
  const _KarmaVoucher({required this.id, required this.code, required this.memberName, required this.muid, required this.taskTitle, required this.hashtag, required this.karma, required this.month, required this.claimed, this.week, this.event, this.description, this.issuedBy, this.issuedAt});
  

@override final  String id;
@override final  String code;
@override final  String memberName;
@override final  String muid;
@override final  String taskTitle;
@override final  String hashtag;
@override final  int karma;
@override final  String month;
@override final  bool claimed;
/// `W1`–`W5`; missing on some imported vouchers.
@override final  String? week;
/// Set on vouchers imported from a spreadsheet for an event.
@override final  String? event;
@override final  String? description;
@override final  String? issuedBy;
@override final  DateTime? issuedAt;

/// Create a copy of KarmaVoucher
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaVoucherCopyWith<_KarmaVoucher> get copyWith => __$KarmaVoucherCopyWithImpl<_KarmaVoucher>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaVoucher&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.taskTitle, taskTitle) || other.taskTitle == taskTitle)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.month, month) || other.month == month)&&(identical(other.claimed, claimed) || other.claimed == claimed)&&(identical(other.week, week) || other.week == week)&&(identical(other.event, event) || other.event == event)&&(identical(other.description, description) || other.description == description)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,code,memberName,muid,taskTitle,hashtag,karma,month,claimed,week,event,description,issuedBy,issuedAt);
}

@override
String toString() {
    return 'KarmaVoucher(id: $id, code: $code, memberName: $memberName, muid: $muid, taskTitle: $taskTitle, hashtag: $hashtag, karma: $karma, month: $month, claimed: $claimed, week: $week, event: $event, description: $description, issuedBy: $issuedBy, issuedAt: $issuedAt)';
}


}

/// @nodoc
abstract mixin class _$KarmaVoucherCopyWith<$Res> implements $KarmaVoucherCopyWith<$Res> {
  factory _$KarmaVoucherCopyWith(_KarmaVoucher value, $Res Function(_KarmaVoucher) _then) = __$KarmaVoucherCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String memberName, String muid, String taskTitle, String hashtag, int karma, String month, bool claimed, String? week, String? event, String? description, String? issuedBy, DateTime? issuedAt
});




}
/// @nodoc
class __$KarmaVoucherCopyWithImpl<$Res>
    implements _$KarmaVoucherCopyWith<$Res> {
  __$KarmaVoucherCopyWithImpl(this._self, this._then);

  final _KarmaVoucher _self;
  final $Res Function(_KarmaVoucher) _then;

/// Create a copy of KarmaVoucher
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? memberName = null,Object? muid = null,Object? taskTitle = null,Object? hashtag = null,Object? karma = null,Object? month = null,Object? claimed = null,Object? week = freezed,Object? event = freezed,Object? description = freezed,Object? issuedBy = freezed,Object? issuedAt = freezed,}) {
  return _then(_KarmaVoucher(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,taskTitle: null == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,claimed: null == claimed ? _self.claimed : claimed // ignore: cast_nullable_to_non_nullable
as bool,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
