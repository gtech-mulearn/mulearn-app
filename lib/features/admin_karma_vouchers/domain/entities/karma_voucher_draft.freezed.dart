// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_voucher_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KarmaVoucherDraft {

/// The member's muid or email.
 String get member;/// The task's hashtag, exactly as on the task.
 String get hashtag; int? get karma; String? get month; String? get week;
/// Create a copy of KarmaVoucherDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaVoucherDraftCopyWith<KarmaVoucherDraft> get copyWith => _$KarmaVoucherDraftCopyWithImpl<KarmaVoucherDraft>(this as KarmaVoucherDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KarmaVoucherDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaVoucherDraft&&(identical(other.member, _this.member) || other.member == _this.member)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.week, _this.week) || other.week == _this.week));
}


@override
int get hashCode {
  final _this = this as KarmaVoucherDraft;
  return Object.hash(runtimeType,_this.member,_this.hashtag,_this.karma,_this.month,_this.week);
}

@override
String toString() {
  final _this = this as KarmaVoucherDraft;
  return 'KarmaVoucherDraft(member: ${_this.member}, hashtag: ${_this.hashtag}, karma: ${_this.karma}, month: ${_this.month}, week: ${_this.week})';
}


}

/// @nodoc
abstract mixin class $KarmaVoucherDraftCopyWith<$Res>  {
  factory $KarmaVoucherDraftCopyWith(KarmaVoucherDraft value, $Res Function(KarmaVoucherDraft) _then) = _$KarmaVoucherDraftCopyWithImpl;
@useResult
$Res call({
 String member, String hashtag, int? karma, String? month, String? week
});




}
/// @nodoc
class _$KarmaVoucherDraftCopyWithImpl<$Res>
    implements $KarmaVoucherDraftCopyWith<$Res> {
  _$KarmaVoucherDraftCopyWithImpl(this._self, this._then);

  final KarmaVoucherDraft _self;
  final $Res Function(KarmaVoucherDraft) _then;

/// Create a copy of KarmaVoucherDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? member = null,Object? hashtag = null,Object? karma = freezed,Object? month = freezed,Object? week = freezed,}) {
  return _then(KarmaVoucherDraft(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String?,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KarmaVoucherDraft].
extension KarmaVoucherDraftPatterns on KarmaVoucherDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaVoucherDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaVoucherDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaVoucherDraft value)  $default,){
final _that = this;
switch (_that) {
case _KarmaVoucherDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaVoucherDraft value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaVoucherDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String member,  String hashtag,  int? karma,  String? month,  String? week)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KarmaVoucherDraft() when $default != null:
return $default(_that.member,_that.hashtag,_that.karma,_that.month,_that.week);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String member,  String hashtag,  int? karma,  String? month,  String? week)  $default,) {final _that = this;
switch (_that) {
case _KarmaVoucherDraft():
return $default(_that.member,_that.hashtag,_that.karma,_that.month,_that.week);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String member,  String hashtag,  int? karma,  String? month,  String? week)?  $default,) {final _that = this;
switch (_that) {
case _KarmaVoucherDraft() when $default != null:
return $default(_that.member,_that.hashtag,_that.karma,_that.month,_that.week);case _:
  return null;

}
}

}

/// @nodoc


class _KarmaVoucherDraft extends KarmaVoucherDraft {
  const _KarmaVoucherDraft({required this.member, required this.hashtag, required this.karma, required this.month, required this.week}): super._();
  

/// The member's muid or email.
@override final  String member;
/// The task's hashtag, exactly as on the task.
@override final  String hashtag;
@override final  int? karma;
@override final  String? month;
@override final  String? week;

/// Create a copy of KarmaVoucherDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaVoucherDraftCopyWith<_KarmaVoucherDraft> get copyWith => __$KarmaVoucherDraftCopyWithImpl<_KarmaVoucherDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaVoucherDraft&&(identical(other.member, member) || other.member == member)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.month, month) || other.month == month)&&(identical(other.week, week) || other.week == week));
}


@override
int get hashCode {
    return Object.hash(runtimeType,member,hashtag,karma,month,week);
}

@override
String toString() {
    return 'KarmaVoucherDraft(member: $member, hashtag: $hashtag, karma: $karma, month: $month, week: $week)';
}


}

/// @nodoc
abstract mixin class _$KarmaVoucherDraftCopyWith<$Res> implements $KarmaVoucherDraftCopyWith<$Res> {
  factory _$KarmaVoucherDraftCopyWith(_KarmaVoucherDraft value, $Res Function(_KarmaVoucherDraft) _then) = __$KarmaVoucherDraftCopyWithImpl;
@override @useResult
$Res call({
 String member, String hashtag, int? karma, String? month, String? week
});




}
/// @nodoc
class __$KarmaVoucherDraftCopyWithImpl<$Res>
    implements _$KarmaVoucherDraftCopyWith<$Res> {
  __$KarmaVoucherDraftCopyWithImpl(this._self, this._then);

  final _KarmaVoucherDraft _self;
  final $Res Function(_KarmaVoucherDraft) _then;

/// Create a copy of KarmaVoucherDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? member = null,Object? hashtag = null,Object? karma = freezed,Object? month = freezed,Object? week = freezed,}) {
  return _then(_KarmaVoucherDraft(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String?,week: freezed == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
