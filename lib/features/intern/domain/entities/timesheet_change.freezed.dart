// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetChange {

 TimesheetText get from; TimesheetText get to;/// Why it was changed; the Lead sees it.
 String get reason;/// The fields that attempts before this one sent. They failed, but can
/// be saved all the same, with only the answer lost. So these are sent
/// again, also when they say what they did at first.
 Set<String> get sentBefore;
/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetChangeCopyWith<TimesheetChange> get copyWith => _$TimesheetChangeCopyWithImpl<TimesheetChange>(this as TimesheetChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetChange&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&const DeepCollectionEquality().equals(other.sentBefore, _this.sentBefore));
}


@override
int get hashCode {
  final _this = this as TimesheetChange;
  return Object.hash(runtimeType,_this.from,_this.to,_this.reason,const DeepCollectionEquality().hash(_this.sentBefore));
}

@override
String toString() {
  final _this = this as TimesheetChange;
  return 'TimesheetChange(from: ${_this.from}, to: ${_this.to}, reason: ${_this.reason}, sentBefore: ${_this.sentBefore})';
}


}

/// @nodoc
abstract mixin class $TimesheetChangeCopyWith<$Res>  {
  factory $TimesheetChangeCopyWith(TimesheetChange value, $Res Function(TimesheetChange) _then) = _$TimesheetChangeCopyWithImpl;
@useResult
$Res call({
 TimesheetText from, TimesheetText to, String reason, Set<String> sentBefore
});


$TimesheetTextCopyWith<$Res> get from;$TimesheetTextCopyWith<$Res> get to;

}
/// @nodoc
class _$TimesheetChangeCopyWithImpl<$Res>
    implements $TimesheetChangeCopyWith<$Res> {
  _$TimesheetChangeCopyWithImpl(this._self, this._then);

  final TimesheetChange _self;
  final $Res Function(TimesheetChange) _then;

/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? reason = null,Object? sentBefore = null,}) {
  return _then(TimesheetChange(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as TimesheetText,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as TimesheetText,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,sentBefore: null == sentBefore ? _self.sentBefore : sentBefore // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}
/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<$Res> get from {
  
  return $TimesheetTextCopyWith<$Res>(_self.from, (value) {
    return _then(_self.copyWith(from: value));
  });
}/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<$Res> get to {
  
  return $TimesheetTextCopyWith<$Res>(_self.to, (value) {
    return _then(_self.copyWith(to: value));
  });
}
}


/// Adds pattern-matching-related methods to [TimesheetChange].
extension TimesheetChangePatterns on TimesheetChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetChange value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetChange value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TimesheetText from,  TimesheetText to,  String reason,  Set<String> sentBefore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetChange() when $default != null:
return $default(_that.from,_that.to,_that.reason,_that.sentBefore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TimesheetText from,  TimesheetText to,  String reason,  Set<String> sentBefore)  $default,) {final _that = this;
switch (_that) {
case _TimesheetChange():
return $default(_that.from,_that.to,_that.reason,_that.sentBefore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TimesheetText from,  TimesheetText to,  String reason,  Set<String> sentBefore)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetChange() when $default != null:
return $default(_that.from,_that.to,_that.reason,_that.sentBefore);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetChange extends TimesheetChange {
  const _TimesheetChange({required this.from, required this.to, required this.reason,  Set<String> sentBefore = const <String>{}}): _sentBefore = sentBefore,super._();
  

@override final  TimesheetText from;
@override final  TimesheetText to;
/// Why it was changed; the Lead sees it.
@override final  String reason;
/// The fields that attempts before this one sent. They failed, but can
/// be saved all the same, with only the answer lost. So these are sent
/// again, also when they say what they did at first.
 final  Set<String> _sentBefore;
/// The fields that attempts before this one sent. They failed, but can
/// be saved all the same, with only the answer lost. So these are sent
/// again, also when they say what they did at first.
@override@JsonKey() Set<String> get sentBefore {
  if (_sentBefore is EqualUnmodifiableSetView) return _sentBefore;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_sentBefore);
}


/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetChangeCopyWith<_TimesheetChange> get copyWith => __$TimesheetChangeCopyWithImpl<_TimesheetChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetChange&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other.sentBefore, _sentBefore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from,to,reason,const DeepCollectionEquality().hash(_sentBefore));
}

@override
String toString() {
    return 'TimesheetChange(from: $from, to: $to, reason: $reason, sentBefore: $sentBefore)';
}


}

/// @nodoc
abstract mixin class _$TimesheetChangeCopyWith<$Res> implements $TimesheetChangeCopyWith<$Res> {
  factory _$TimesheetChangeCopyWith(_TimesheetChange value, $Res Function(_TimesheetChange) _then) = __$TimesheetChangeCopyWithImpl;
@override @useResult
$Res call({
 TimesheetText from, TimesheetText to, String reason, Set<String> sentBefore
});


@override $TimesheetTextCopyWith<$Res> get from;@override $TimesheetTextCopyWith<$Res> get to;

}
/// @nodoc
class __$TimesheetChangeCopyWithImpl<$Res>
    implements _$TimesheetChangeCopyWith<$Res> {
  __$TimesheetChangeCopyWithImpl(this._self, this._then);

  final _TimesheetChange _self;
  final $Res Function(_TimesheetChange) _then;

/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? reason = null,Object? sentBefore = null,}) {
  return _then(_TimesheetChange(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as TimesheetText,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as TimesheetText,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,sentBefore: null == sentBefore ? _self._sentBefore : sentBefore // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<$Res> get from {
  
  return $TimesheetTextCopyWith<$Res>(_self.from, (value) {
    return _then(_self.copyWith(from: value));
  });
}/// Create a copy of TimesheetChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<$Res> get to {
  
  return $TimesheetTextCopyWith<$Res>(_self.to, (value) {
    return _then(_self.copyWith(to: value));
  });
}
}

// dart format on
