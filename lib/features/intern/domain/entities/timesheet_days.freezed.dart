// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_days.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetDays {

/// The day it is in India.
 DateTime get today;/// The logged days of the month it is today, and of the one it was
/// yesterday.
 Set<DateTime> get logged;/// Null while it isn't known: then the backend decides what can be
/// logged.
 TimesheetPrefill? get prefill;/// The intern's approved leave; null while it isn't known.
 List<InternLeave>? get leave;/// The day the intern was added to their first team; null when it isn't
/// known.
 DateTime? get addedOn;
/// Create a copy of TimesheetDays
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetDaysCopyWith<TimesheetDays> get copyWith => _$TimesheetDaysCopyWithImpl<TimesheetDays>(this as TimesheetDays, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetDays;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetDays&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.logged, _this.logged)&&(identical(other.prefill, _this.prefill) || other.prefill == _this.prefill)&&const DeepCollectionEquality().equals(other.leave, _this.leave)&&(identical(other.addedOn, _this.addedOn) || other.addedOn == _this.addedOn));
}


@override
int get hashCode {
  final _this = this as TimesheetDays;
  return Object.hash(runtimeType,_this.today,const DeepCollectionEquality().hash(_this.logged),_this.prefill,const DeepCollectionEquality().hash(_this.leave),_this.addedOn);
}

@override
String toString() {
  final _this = this as TimesheetDays;
  return 'TimesheetDays(today: ${_this.today}, logged: ${_this.logged}, prefill: ${_this.prefill}, leave: ${_this.leave}, addedOn: ${_this.addedOn})';
}


}

/// @nodoc
abstract mixin class $TimesheetDaysCopyWith<$Res>  {
  factory $TimesheetDaysCopyWith(TimesheetDays value, $Res Function(TimesheetDays) _then) = _$TimesheetDaysCopyWithImpl;
@useResult
$Res call({
 DateTime today, Set<DateTime> logged, TimesheetPrefill? prefill, List<InternLeave>? leave, DateTime? addedOn
});


$TimesheetPrefillCopyWith<$Res>? get prefill;

}
/// @nodoc
class _$TimesheetDaysCopyWithImpl<$Res>
    implements $TimesheetDaysCopyWith<$Res> {
  _$TimesheetDaysCopyWithImpl(this._self, this._then);

  final TimesheetDays _self;
  final $Res Function(TimesheetDays) _then;

/// Create a copy of TimesheetDays
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? logged = null,Object? prefill = freezed,Object? leave = freezed,Object? addedOn = freezed,}) {
  return _then(TimesheetDays(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,logged: null == logged ? _self.logged : logged // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,prefill: freezed == prefill ? _self.prefill : prefill // ignore: cast_nullable_to_non_nullable
as TimesheetPrefill?,leave: freezed == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as List<InternLeave>?,addedOn: freezed == addedOn ? _self.addedOn : addedOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of TimesheetDays
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetPrefillCopyWith<$Res>? get prefill {
    if (_self.prefill == null) {
    return null;
  }

  return $TimesheetPrefillCopyWith<$Res>(_self.prefill!, (value) {
    return _then(_self.copyWith(prefill: value));
  });
}
}


/// Adds pattern-matching-related methods to [TimesheetDays].
extension TimesheetDaysPatterns on TimesheetDays {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetDays value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetDays() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetDays value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetDays():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetDays value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetDays() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  Set<DateTime> logged,  TimesheetPrefill? prefill,  List<InternLeave>? leave,  DateTime? addedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetDays() when $default != null:
return $default(_that.today,_that.logged,_that.prefill,_that.leave,_that.addedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  Set<DateTime> logged,  TimesheetPrefill? prefill,  List<InternLeave>? leave,  DateTime? addedOn)  $default,) {final _that = this;
switch (_that) {
case _TimesheetDays():
return $default(_that.today,_that.logged,_that.prefill,_that.leave,_that.addedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  Set<DateTime> logged,  TimesheetPrefill? prefill,  List<InternLeave>? leave,  DateTime? addedOn)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetDays() when $default != null:
return $default(_that.today,_that.logged,_that.prefill,_that.leave,_that.addedOn);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetDays extends TimesheetDays {
  const _TimesheetDays({required this.today, required  Set<DateTime> logged, this.prefill,  List<InternLeave>? leave, this.addedOn}): _logged = logged,_leave = leave,super._();
  

/// The day it is in India.
@override final  DateTime today;
/// The logged days of the month it is today, and of the one it was
/// yesterday.
 final  Set<DateTime> _logged;
/// The logged days of the month it is today, and of the one it was
/// yesterday.
@override Set<DateTime> get logged {
  if (_logged is EqualUnmodifiableSetView) return _logged;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_logged);
}

/// Null while it isn't known: then the backend decides what can be
/// logged.
@override final  TimesheetPrefill? prefill;
/// The intern's approved leave; null while it isn't known.
 final  List<InternLeave>? _leave;
/// The intern's approved leave; null while it isn't known.
@override List<InternLeave>? get leave {
  final value = _leave;
  if (value == null) return null;
  if (_leave is EqualUnmodifiableListView) return _leave;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// The day the intern was added to their first team; null when it isn't
/// known.
@override final  DateTime? addedOn;

/// Create a copy of TimesheetDays
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetDaysCopyWith<_TimesheetDays> get copyWith => __$TimesheetDaysCopyWithImpl<_TimesheetDays>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetDays&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.logged, _logged)&&(identical(other.prefill, prefill) || other.prefill == prefill)&&const DeepCollectionEquality().equals(other.leave, _leave)&&(identical(other.addedOn, addedOn) || other.addedOn == addedOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,today,const DeepCollectionEquality().hash(_logged),prefill,const DeepCollectionEquality().hash(_leave),addedOn);
}

@override
String toString() {
    return 'TimesheetDays(today: $today, logged: $logged, prefill: $prefill, leave: $leave, addedOn: $addedOn)';
}


}

/// @nodoc
abstract mixin class _$TimesheetDaysCopyWith<$Res> implements $TimesheetDaysCopyWith<$Res> {
  factory _$TimesheetDaysCopyWith(_TimesheetDays value, $Res Function(_TimesheetDays) _then) = __$TimesheetDaysCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, Set<DateTime> logged, TimesheetPrefill? prefill, List<InternLeave>? leave, DateTime? addedOn
});


@override $TimesheetPrefillCopyWith<$Res>? get prefill;

}
/// @nodoc
class __$TimesheetDaysCopyWithImpl<$Res>
    implements _$TimesheetDaysCopyWith<$Res> {
  __$TimesheetDaysCopyWithImpl(this._self, this._then);

  final _TimesheetDays _self;
  final $Res Function(_TimesheetDays) _then;

/// Create a copy of TimesheetDays
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? logged = null,Object? prefill = freezed,Object? leave = freezed,Object? addedOn = freezed,}) {
  return _then(_TimesheetDays(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,logged: null == logged ? _self._logged : logged // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,prefill: freezed == prefill ? _self.prefill : prefill // ignore: cast_nullable_to_non_nullable
as TimesheetPrefill?,leave: freezed == leave ? _self._leave : leave // ignore: cast_nullable_to_non_nullable
as List<InternLeave>?,addedOn: freezed == addedOn ? _self.addedOn : addedOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of TimesheetDays
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimesheetPrefillCopyWith<$Res>? get prefill {
    if (_self.prefill == null) {
    return null;
  }

  return $TimesheetPrefillCopyWith<$Res>(_self.prefill!, (value) {
    return _then(_self.copyWith(prefill: value));
  });
}
}

// dart format on
