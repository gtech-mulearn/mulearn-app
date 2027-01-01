// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timesheet_text.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimesheetText {

 String get hours; String get description; String get blockers; String get endOfDayNote;
/// Create a copy of TimesheetText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimesheetTextCopyWith<TimesheetText> get copyWith => _$TimesheetTextCopyWithImpl<TimesheetText>(this as TimesheetText, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimesheetText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimesheetText&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.blockers, _this.blockers) || other.blockers == _this.blockers)&&(identical(other.endOfDayNote, _this.endOfDayNote) || other.endOfDayNote == _this.endOfDayNote));
}


@override
int get hashCode {
  final _this = this as TimesheetText;
  return Object.hash(runtimeType,_this.hours,_this.description,_this.blockers,_this.endOfDayNote);
}

@override
String toString() {
  final _this = this as TimesheetText;
  return 'TimesheetText(hours: ${_this.hours}, description: ${_this.description}, blockers: ${_this.blockers}, endOfDayNote: ${_this.endOfDayNote})';
}


}

/// @nodoc
abstract mixin class $TimesheetTextCopyWith<$Res>  {
  factory $TimesheetTextCopyWith(TimesheetText value, $Res Function(TimesheetText) _then) = _$TimesheetTextCopyWithImpl;
@useResult
$Res call({
 String hours, String description, String blockers, String endOfDayNote
});




}
/// @nodoc
class _$TimesheetTextCopyWithImpl<$Res>
    implements $TimesheetTextCopyWith<$Res> {
  _$TimesheetTextCopyWithImpl(this._self, this._then);

  final TimesheetText _self;
  final $Res Function(TimesheetText) _then;

/// Create a copy of TimesheetText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hours = null,Object? description = null,Object? blockers = null,Object? endOfDayNote = null,}) {
  return _then(TimesheetText(
hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,blockers: null == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String,endOfDayNote: null == endOfDayNote ? _self.endOfDayNote : endOfDayNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TimesheetText].
extension TimesheetTextPatterns on TimesheetText {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimesheetText value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimesheetText() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimesheetText value)  $default,){
final _that = this;
switch (_that) {
case _TimesheetText():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimesheetText value)?  $default,){
final _that = this;
switch (_that) {
case _TimesheetText() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String hours,  String description,  String blockers,  String endOfDayNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimesheetText() when $default != null:
return $default(_that.hours,_that.description,_that.blockers,_that.endOfDayNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String hours,  String description,  String blockers,  String endOfDayNote)  $default,) {final _that = this;
switch (_that) {
case _TimesheetText():
return $default(_that.hours,_that.description,_that.blockers,_that.endOfDayNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String hours,  String description,  String blockers,  String endOfDayNote)?  $default,) {final _that = this;
switch (_that) {
case _TimesheetText() when $default != null:
return $default(_that.hours,_that.description,_that.blockers,_that.endOfDayNote);case _:
  return null;

}
}

}

/// @nodoc


class _TimesheetText extends TimesheetText {
  const _TimesheetText({this.hours = '', this.description = '', this.blockers = '', this.endOfDayNote = ''}): super._();
  

@override@JsonKey() final  String hours;
@override@JsonKey() final  String description;
@override@JsonKey() final  String blockers;
@override@JsonKey() final  String endOfDayNote;

/// Create a copy of TimesheetText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimesheetTextCopyWith<_TimesheetText> get copyWith => __$TimesheetTextCopyWithImpl<_TimesheetText>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimesheetText&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.description, description) || other.description == description)&&(identical(other.blockers, blockers) || other.blockers == blockers)&&(identical(other.endOfDayNote, endOfDayNote) || other.endOfDayNote == endOfDayNote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,hours,description,blockers,endOfDayNote);
}

@override
String toString() {
    return 'TimesheetText(hours: $hours, description: $description, blockers: $blockers, endOfDayNote: $endOfDayNote)';
}


}

/// @nodoc
abstract mixin class _$TimesheetTextCopyWith<$Res> implements $TimesheetTextCopyWith<$Res> {
  factory _$TimesheetTextCopyWith(_TimesheetText value, $Res Function(_TimesheetText) _then) = __$TimesheetTextCopyWithImpl;
@override @useResult
$Res call({
 String hours, String description, String blockers, String endOfDayNote
});




}
/// @nodoc
class __$TimesheetTextCopyWithImpl<$Res>
    implements _$TimesheetTextCopyWith<$Res> {
  __$TimesheetTextCopyWithImpl(this._self, this._then);

  final _TimesheetText _self;
  final $Res Function(_TimesheetText) _then;

/// Create a copy of TimesheetText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hours = null,Object? description = null,Object? blockers = null,Object? endOfDayNote = null,}) {
  return _then(_TimesheetText(
hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,blockers: null == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String,endOfDayNote: null == endOfDayNote ? _self.endOfDayNote : endOfDayNote // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
