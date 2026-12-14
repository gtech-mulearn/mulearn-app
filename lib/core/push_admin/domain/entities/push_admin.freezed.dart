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

 String get key; bool get enabled; int get weight; bool get urgent;/// The rule's own settings by backend key (`lead_minutes_min`,
/// `local_hour_start`, `tiers_days`…), as the backend sends them.
 Map<String, Object?> get values;
/// Create a copy of PushRuleConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushRuleConfigCopyWith<PushRuleConfig> get copyWith => _$PushRuleConfigCopyWithImpl<PushRuleConfig>(this as PushRuleConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushRuleConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushRuleConfig&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.urgent, _this.urgent) || other.urgent == _this.urgent)&&const DeepCollectionEquality().equals(other.values, _this.values));
}


@override
int get hashCode {
  final _this = this as PushRuleConfig;
  return Object.hash(runtimeType,_this.key,_this.enabled,_this.weight,_this.urgent,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as PushRuleConfig;
  return 'PushRuleConfig(key: ${_this.key}, enabled: ${_this.enabled}, weight: ${_this.weight}, urgent: ${_this.urgent}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $PushRuleConfigCopyWith<$Res>  {
  factory $PushRuleConfigCopyWith(PushRuleConfig value, $Res Function(PushRuleConfig) _then) = _$PushRuleConfigCopyWithImpl;
@useResult
$Res call({
 String key, bool enabled, int weight, bool urgent, Map<String, Object?> values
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
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? enabled = null,Object? weight = null,Object? urgent = null,Object? values = null,}) {
  return _then(PushRuleConfig(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,urgent: null == urgent ? _self.urgent : urgent // ignore: cast_nullable_to_non_nullable
as bool,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  bool enabled,  int weight,  bool urgent,  Map<String, Object?> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushRuleConfig() when $default != null:
return $default(_that.key,_that.enabled,_that.weight,_that.urgent,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  bool enabled,  int weight,  bool urgent,  Map<String, Object?> values)  $default,) {final _that = this;
switch (_that) {
case _PushRuleConfig():
return $default(_that.key,_that.enabled,_that.weight,_that.urgent,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  bool enabled,  int weight,  bool urgent,  Map<String, Object?> values)?  $default,) {final _that = this;
switch (_that) {
case _PushRuleConfig() when $default != null:
return $default(_that.key,_that.enabled,_that.weight,_that.urgent,_that.values);case _:
  return null;

}
}

}

/// @nodoc


class _PushRuleConfig implements PushRuleConfig {
  const _PushRuleConfig({required this.key, required this.enabled, required this.weight, required this.urgent,  Map<String, Object?> values = const <String, Object?>{}}): _values = values;
  

@override final  String key;
@override final  bool enabled;
@override final  int weight;
@override final  bool urgent;
/// The rule's own settings by backend key (`lead_minutes_min`,
/// `local_hour_start`, `tiers_days`…), as the backend sends them.
 final  Map<String, Object?> _values;
/// The rule's own settings by backend key (`lead_minutes_min`,
/// `local_hour_start`, `tiers_days`…), as the backend sends them.
@override@JsonKey() Map<String, Object?> get values {
  if (_values is EqualUnmodifiableMapView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_values);
}


/// Create a copy of PushRuleConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushRuleConfigCopyWith<_PushRuleConfig> get copyWith => __$PushRuleConfigCopyWithImpl<_PushRuleConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushRuleConfig&&(identical(other.key, key) || other.key == key)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.urgent, urgent) || other.urgent == urgent)&&const DeepCollectionEquality().equals(other.values, _values));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,enabled,weight,urgent,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'PushRuleConfig(key: $key, enabled: $enabled, weight: $weight, urgent: $urgent, values: $values)';
}


}

/// @nodoc
abstract mixin class _$PushRuleConfigCopyWith<$Res> implements $PushRuleConfigCopyWith<$Res> {
  factory _$PushRuleConfigCopyWith(_PushRuleConfig value, $Res Function(_PushRuleConfig) _then) = __$PushRuleConfigCopyWithImpl;
@override @useResult
$Res call({
 String key, bool enabled, int weight, bool urgent, Map<String, Object?> values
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
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? enabled = null,Object? weight = null,Object? urgent = null,Object? values = null,}) {
  return _then(_PushRuleConfig(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,urgent: null == urgent ? _self.urgent : urgent // ignore: cast_nullable_to_non_nullable
as bool,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}

/// @nodoc
mixin _$PushAdminConfig {

 bool get configured; PushGlobalConfig get global; List<PushRuleConfig> get rules; Map<String, bool> get types;/// What a save accepts for each numeric global setting, by backend key
/// (`daily_cap`, `nudge_window_end`…).
 Map<String, PushLimit> get limits;
/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushAdminConfigCopyWith<PushAdminConfig> get copyWith => _$PushAdminConfigCopyWithImpl<PushAdminConfig>(this as PushAdminConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushAdminConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushAdminConfig&&(identical(other.configured, _this.configured) || other.configured == _this.configured)&&(identical(other.global, _this.global) || other.global == _this.global)&&const DeepCollectionEquality().equals(other.rules, _this.rules)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.limits, _this.limits));
}


@override
int get hashCode {
  final _this = this as PushAdminConfig;
  return Object.hash(runtimeType,_this.configured,_this.global,const DeepCollectionEquality().hash(_this.rules),const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.limits));
}

@override
String toString() {
  final _this = this as PushAdminConfig;
  return 'PushAdminConfig(configured: ${_this.configured}, global: ${_this.global}, rules: ${_this.rules}, types: ${_this.types}, limits: ${_this.limits})';
}


}

/// @nodoc
abstract mixin class $PushAdminConfigCopyWith<$Res>  {
  factory $PushAdminConfigCopyWith(PushAdminConfig value, $Res Function(PushAdminConfig) _then) = _$PushAdminConfigCopyWithImpl;
@useResult
$Res call({
 bool configured, PushGlobalConfig global, List<PushRuleConfig> rules, Map<String, bool> types, Map<String, PushLimit> limits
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
@pragma('vm:prefer-inline') @override $Res call({Object? configured = null,Object? global = null,Object? rules = null,Object? types = null,Object? limits = null,}) {
  return _then(PushAdminConfig(
configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,global: null == global ? _self.global : global // ignore: cast_nullable_to_non_nullable
as PushGlobalConfig,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<PushRuleConfig>,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as Map<String, PushLimit>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool configured,  PushGlobalConfig global,  List<PushRuleConfig> rules,  Map<String, bool> types,  Map<String, PushLimit> limits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushAdminConfig() when $default != null:
return $default(_that.configured,_that.global,_that.rules,_that.types,_that.limits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool configured,  PushGlobalConfig global,  List<PushRuleConfig> rules,  Map<String, bool> types,  Map<String, PushLimit> limits)  $default,) {final _that = this;
switch (_that) {
case _PushAdminConfig():
return $default(_that.configured,_that.global,_that.rules,_that.types,_that.limits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool configured,  PushGlobalConfig global,  List<PushRuleConfig> rules,  Map<String, bool> types,  Map<String, PushLimit> limits)?  $default,) {final _that = this;
switch (_that) {
case _PushAdminConfig() when $default != null:
return $default(_that.configured,_that.global,_that.rules,_that.types,_that.limits);case _:
  return null;

}
}

}

/// @nodoc


class _PushAdminConfig implements PushAdminConfig {
  const _PushAdminConfig({required this.configured, required this.global, required  List<PushRuleConfig> rules, required  Map<String, bool> types, required  Map<String, PushLimit> limits}): _rules = rules,_types = types,_limits = limits;
  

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

/// What a save accepts for each numeric global setting, by backend key
/// (`daily_cap`, `nudge_window_end`…).
 final  Map<String, PushLimit> _limits;
/// What a save accepts for each numeric global setting, by backend key
/// (`daily_cap`, `nudge_window_end`…).
@override Map<String, PushLimit> get limits {
  if (_limits is EqualUnmodifiableMapView) return _limits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_limits);
}


/// Create a copy of PushAdminConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushAdminConfigCopyWith<_PushAdminConfig> get copyWith => __$PushAdminConfigCopyWithImpl<_PushAdminConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushAdminConfig&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.global, global) || other.global == global)&&const DeepCollectionEquality().equals(other.rules, _rules)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.limits, _limits));
}


@override
int get hashCode {
    return Object.hash(runtimeType,configured,global,const DeepCollectionEquality().hash(_rules),const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_limits));
}

@override
String toString() {
    return 'PushAdminConfig(configured: $configured, global: $global, rules: $rules, types: $types, limits: $limits)';
}


}

/// @nodoc
abstract mixin class _$PushAdminConfigCopyWith<$Res> implements $PushAdminConfigCopyWith<$Res> {
  factory _$PushAdminConfigCopyWith(_PushAdminConfig value, $Res Function(_PushAdminConfig) _then) = __$PushAdminConfigCopyWithImpl;
@override @useResult
$Res call({
 bool configured, PushGlobalConfig global, List<PushRuleConfig> rules, Map<String, bool> types, Map<String, PushLimit> limits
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
@override @pragma('vm:prefer-inline') $Res call({Object? configured = null,Object? global = null,Object? rules = null,Object? types = null,Object? limits = null,}) {
  return _then(_PushAdminConfig(
configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,global: null == global ? _self.global : global // ignore: cast_nullable_to_non_nullable
as PushGlobalConfig,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<PushRuleConfig>,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,limits: null == limits ? _self._limits : limits // ignore: cast_nullable_to_non_nullable
as Map<String, PushLimit>,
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

// dart format on
