// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_log_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ErrorLogSummary {

/// The share of all members (0–100) whose requests appear in the log.
 double get affectedPercent;
/// Create a copy of ErrorLogSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorLogSummaryCopyWith<ErrorLogSummary> get copyWith => _$ErrorLogSummaryCopyWithImpl<ErrorLogSummary>(this as ErrorLogSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ErrorLogSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorLogSummary&&(identical(other.affectedPercent, _this.affectedPercent) || other.affectedPercent == _this.affectedPercent));
}


@override
int get hashCode {
  final _this = this as ErrorLogSummary;
  return Object.hash(runtimeType,_this.affectedPercent);
}

@override
String toString() {
  final _this = this as ErrorLogSummary;
  return 'ErrorLogSummary(affectedPercent: ${_this.affectedPercent})';
}


}

/// @nodoc
abstract mixin class $ErrorLogSummaryCopyWith<$Res>  {
  factory $ErrorLogSummaryCopyWith(ErrorLogSummary value, $Res Function(ErrorLogSummary) _then) = _$ErrorLogSummaryCopyWithImpl;
@useResult
$Res call({
 double affectedPercent
});




}
/// @nodoc
class _$ErrorLogSummaryCopyWithImpl<$Res>
    implements $ErrorLogSummaryCopyWith<$Res> {
  _$ErrorLogSummaryCopyWithImpl(this._self, this._then);

  final ErrorLogSummary _self;
  final $Res Function(ErrorLogSummary) _then;

/// Create a copy of ErrorLogSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? affectedPercent = null,}) {
  return _then(ErrorLogSummary(
affectedPercent: null == affectedPercent ? _self.affectedPercent : affectedPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorLogSummary].
extension ErrorLogSummaryPatterns on ErrorLogSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorLogSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorLogSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorLogSummary value)  $default,){
final _that = this;
switch (_that) {
case _ErrorLogSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorLogSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorLogSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double affectedPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorLogSummary() when $default != null:
return $default(_that.affectedPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double affectedPercent)  $default,) {final _that = this;
switch (_that) {
case _ErrorLogSummary():
return $default(_that.affectedPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double affectedPercent)?  $default,) {final _that = this;
switch (_that) {
case _ErrorLogSummary() when $default != null:
return $default(_that.affectedPercent);case _:
  return null;

}
}

}

/// @nodoc


class _ErrorLogSummary implements ErrorLogSummary {
  const _ErrorLogSummary({required this.affectedPercent});
  

/// The share of all members (0–100) whose requests appear in the log.
@override final  double affectedPercent;

/// Create a copy of ErrorLogSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorLogSummaryCopyWith<_ErrorLogSummary> get copyWith => __$ErrorLogSummaryCopyWithImpl<_ErrorLogSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorLogSummary&&(identical(other.affectedPercent, affectedPercent) || other.affectedPercent == affectedPercent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,affectedPercent);
}

@override
String toString() {
    return 'ErrorLogSummary(affectedPercent: $affectedPercent)';
}


}

/// @nodoc
abstract mixin class _$ErrorLogSummaryCopyWith<$Res> implements $ErrorLogSummaryCopyWith<$Res> {
  factory _$ErrorLogSummaryCopyWith(_ErrorLogSummary value, $Res Function(_ErrorLogSummary) _then) = __$ErrorLogSummaryCopyWithImpl;
@override @useResult
$Res call({
 double affectedPercent
});




}
/// @nodoc
class __$ErrorLogSummaryCopyWithImpl<$Res>
    implements _$ErrorLogSummaryCopyWith<$Res> {
  __$ErrorLogSummaryCopyWithImpl(this._self, this._then);

  final _ErrorLogSummary _self;
  final $Res Function(_ErrorLogSummary) _then;

/// Create a copy of ErrorLogSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? affectedPercent = null,}) {
  return _then(_ErrorLogSummary(
affectedPercent: null == affectedPercent ? _self.affectedPercent : affectedPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
