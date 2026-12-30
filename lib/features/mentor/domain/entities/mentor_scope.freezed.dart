// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_scope.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MentorScope {

 MentorScopeType get type; String get id; String get name; MentorScopeMetrics get metrics;
/// Create a copy of MentorScope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorScopeCopyWith<MentorScope> get copyWith => _$MentorScopeCopyWithImpl<MentorScope>(this as MentorScope, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorScope;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorScope&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.metrics, _this.metrics) || other.metrics == _this.metrics));
}


@override
int get hashCode {
  final _this = this as MentorScope;
  return Object.hash(runtimeType,_this.type,_this.id,_this.name,_this.metrics);
}

@override
String toString() {
  final _this = this as MentorScope;
  return 'MentorScope(type: ${_this.type}, id: ${_this.id}, name: ${_this.name}, metrics: ${_this.metrics})';
}


}

/// @nodoc
abstract mixin class $MentorScopeCopyWith<$Res>  {
  factory $MentorScopeCopyWith(MentorScope value, $Res Function(MentorScope) _then) = _$MentorScopeCopyWithImpl;
@useResult
$Res call({
 MentorScopeType type, String id, String name, MentorScopeMetrics metrics
});


$MentorScopeMetricsCopyWith<$Res> get metrics;

}
/// @nodoc
class _$MentorScopeCopyWithImpl<$Res>
    implements $MentorScopeCopyWith<$Res> {
  _$MentorScopeCopyWithImpl(this._self, this._then);

  final MentorScope _self;
  final $Res Function(MentorScope) _then;

/// Create a copy of MentorScope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? id = null,Object? name = null,Object? metrics = null,}) {
  return _then(MentorScope(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MentorScopeType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as MentorScopeMetrics,
  ));
}
/// Create a copy of MentorScope
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MentorScopeMetricsCopyWith<$Res> get metrics {
  
  return $MentorScopeMetricsCopyWith<$Res>(_self.metrics, (value) {
    return _then(_self.copyWith(metrics: value));
  });
}
}


/// Adds pattern-matching-related methods to [MentorScope].
extension MentorScopePatterns on MentorScope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorScope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorScope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorScope value)  $default,){
final _that = this;
switch (_that) {
case _MentorScope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorScope value)?  $default,){
final _that = this;
switch (_that) {
case _MentorScope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MentorScopeType type,  String id,  String name,  MentorScopeMetrics metrics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorScope() when $default != null:
return $default(_that.type,_that.id,_that.name,_that.metrics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MentorScopeType type,  String id,  String name,  MentorScopeMetrics metrics)  $default,) {final _that = this;
switch (_that) {
case _MentorScope():
return $default(_that.type,_that.id,_that.name,_that.metrics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MentorScopeType type,  String id,  String name,  MentorScopeMetrics metrics)?  $default,) {final _that = this;
switch (_that) {
case _MentorScope() when $default != null:
return $default(_that.type,_that.id,_that.name,_that.metrics);case _:
  return null;

}
}

}

/// @nodoc


class _MentorScope implements MentorScope {
  const _MentorScope({required this.type, required this.id, required this.name, required this.metrics});
  

@override final  MentorScopeType type;
@override final  String id;
@override final  String name;
@override final  MentorScopeMetrics metrics;

/// Create a copy of MentorScope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorScopeCopyWith<_MentorScope> get copyWith => __$MentorScopeCopyWithImpl<_MentorScope>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorScope&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.metrics, metrics) || other.metrics == metrics));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,id,name,metrics);
}

@override
String toString() {
    return 'MentorScope(type: $type, id: $id, name: $name, metrics: $metrics)';
}


}

/// @nodoc
abstract mixin class _$MentorScopeCopyWith<$Res> implements $MentorScopeCopyWith<$Res> {
  factory _$MentorScopeCopyWith(_MentorScope value, $Res Function(_MentorScope) _then) = __$MentorScopeCopyWithImpl;
@override @useResult
$Res call({
 MentorScopeType type, String id, String name, MentorScopeMetrics metrics
});


@override $MentorScopeMetricsCopyWith<$Res> get metrics;

}
/// @nodoc
class __$MentorScopeCopyWithImpl<$Res>
    implements _$MentorScopeCopyWith<$Res> {
  __$MentorScopeCopyWithImpl(this._self, this._then);

  final _MentorScope _self;
  final $Res Function(_MentorScope) _then;

/// Create a copy of MentorScope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? id = null,Object? name = null,Object? metrics = null,}) {
  return _then(_MentorScope(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MentorScopeType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as MentorScopeMetrics,
  ));
}

/// Create a copy of MentorScope
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MentorScopeMetricsCopyWith<$Res> get metrics {
  
  return $MentorScopeMetricsCopyWith<$Res>(_self.metrics, (value) {
    return _then(_self.copyWith(metrics: value));
  });
}
}

/// @nodoc
mixin _$MentorScopeMetrics {

 int get totalLearners; int get activeLearners; int get upcomingSessions; int get completedSessions; int get pendingTasks;/// Learning circles in the scope; null for a company, which has none.
 int? get circles; int get openOpportunities; int get igTasks;
/// Create a copy of MentorScopeMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorScopeMetricsCopyWith<MentorScopeMetrics> get copyWith => _$MentorScopeMetricsCopyWithImpl<MentorScopeMetrics>(this as MentorScopeMetrics, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorScopeMetrics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorScopeMetrics&&(identical(other.totalLearners, _this.totalLearners) || other.totalLearners == _this.totalLearners)&&(identical(other.activeLearners, _this.activeLearners) || other.activeLearners == _this.activeLearners)&&(identical(other.upcomingSessions, _this.upcomingSessions) || other.upcomingSessions == _this.upcomingSessions)&&(identical(other.completedSessions, _this.completedSessions) || other.completedSessions == _this.completedSessions)&&(identical(other.pendingTasks, _this.pendingTasks) || other.pendingTasks == _this.pendingTasks)&&(identical(other.circles, _this.circles) || other.circles == _this.circles)&&(identical(other.openOpportunities, _this.openOpportunities) || other.openOpportunities == _this.openOpportunities)&&(identical(other.igTasks, _this.igTasks) || other.igTasks == _this.igTasks));
}


@override
int get hashCode {
  final _this = this as MentorScopeMetrics;
  return Object.hash(runtimeType,_this.totalLearners,_this.activeLearners,_this.upcomingSessions,_this.completedSessions,_this.pendingTasks,_this.circles,_this.openOpportunities,_this.igTasks);
}

@override
String toString() {
  final _this = this as MentorScopeMetrics;
  return 'MentorScopeMetrics(totalLearners: ${_this.totalLearners}, activeLearners: ${_this.activeLearners}, upcomingSessions: ${_this.upcomingSessions}, completedSessions: ${_this.completedSessions}, pendingTasks: ${_this.pendingTasks}, circles: ${_this.circles}, openOpportunities: ${_this.openOpportunities}, igTasks: ${_this.igTasks})';
}


}

/// @nodoc
abstract mixin class $MentorScopeMetricsCopyWith<$Res>  {
  factory $MentorScopeMetricsCopyWith(MentorScopeMetrics value, $Res Function(MentorScopeMetrics) _then) = _$MentorScopeMetricsCopyWithImpl;
@useResult
$Res call({
 int totalLearners, int activeLearners, int upcomingSessions, int completedSessions, int pendingTasks, int? circles, int openOpportunities, int igTasks
});




}
/// @nodoc
class _$MentorScopeMetricsCopyWithImpl<$Res>
    implements $MentorScopeMetricsCopyWith<$Res> {
  _$MentorScopeMetricsCopyWithImpl(this._self, this._then);

  final MentorScopeMetrics _self;
  final $Res Function(MentorScopeMetrics) _then;

/// Create a copy of MentorScopeMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalLearners = null,Object? activeLearners = null,Object? upcomingSessions = null,Object? completedSessions = null,Object? pendingTasks = null,Object? circles = freezed,Object? openOpportunities = null,Object? igTasks = null,}) {
  return _then(MentorScopeMetrics(
totalLearners: null == totalLearners ? _self.totalLearners : totalLearners // ignore: cast_nullable_to_non_nullable
as int,activeLearners: null == activeLearners ? _self.activeLearners : activeLearners // ignore: cast_nullable_to_non_nullable
as int,upcomingSessions: null == upcomingSessions ? _self.upcomingSessions : upcomingSessions // ignore: cast_nullable_to_non_nullable
as int,completedSessions: null == completedSessions ? _self.completedSessions : completedSessions // ignore: cast_nullable_to_non_nullable
as int,pendingTasks: null == pendingTasks ? _self.pendingTasks : pendingTasks // ignore: cast_nullable_to_non_nullable
as int,circles: freezed == circles ? _self.circles : circles // ignore: cast_nullable_to_non_nullable
as int?,openOpportunities: null == openOpportunities ? _self.openOpportunities : openOpportunities // ignore: cast_nullable_to_non_nullable
as int,igTasks: null == igTasks ? _self.igTasks : igTasks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorScopeMetrics].
extension MentorScopeMetricsPatterns on MentorScopeMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorScopeMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorScopeMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorScopeMetrics value)  $default,){
final _that = this;
switch (_that) {
case _MentorScopeMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorScopeMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _MentorScopeMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalLearners,  int activeLearners,  int upcomingSessions,  int completedSessions,  int pendingTasks,  int? circles,  int openOpportunities,  int igTasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorScopeMetrics() when $default != null:
return $default(_that.totalLearners,_that.activeLearners,_that.upcomingSessions,_that.completedSessions,_that.pendingTasks,_that.circles,_that.openOpportunities,_that.igTasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalLearners,  int activeLearners,  int upcomingSessions,  int completedSessions,  int pendingTasks,  int? circles,  int openOpportunities,  int igTasks)  $default,) {final _that = this;
switch (_that) {
case _MentorScopeMetrics():
return $default(_that.totalLearners,_that.activeLearners,_that.upcomingSessions,_that.completedSessions,_that.pendingTasks,_that.circles,_that.openOpportunities,_that.igTasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalLearners,  int activeLearners,  int upcomingSessions,  int completedSessions,  int pendingTasks,  int? circles,  int openOpportunities,  int igTasks)?  $default,) {final _that = this;
switch (_that) {
case _MentorScopeMetrics() when $default != null:
return $default(_that.totalLearners,_that.activeLearners,_that.upcomingSessions,_that.completedSessions,_that.pendingTasks,_that.circles,_that.openOpportunities,_that.igTasks);case _:
  return null;

}
}

}

/// @nodoc


class _MentorScopeMetrics implements MentorScopeMetrics {
  const _MentorScopeMetrics({this.totalLearners = 0, this.activeLearners = 0, this.upcomingSessions = 0, this.completedSessions = 0, this.pendingTasks = 0, this.circles, this.openOpportunities = 0, this.igTasks = 0});
  

@override@JsonKey() final  int totalLearners;
@override@JsonKey() final  int activeLearners;
@override@JsonKey() final  int upcomingSessions;
@override@JsonKey() final  int completedSessions;
@override@JsonKey() final  int pendingTasks;
/// Learning circles in the scope; null for a company, which has none.
@override final  int? circles;
@override@JsonKey() final  int openOpportunities;
@override@JsonKey() final  int igTasks;

/// Create a copy of MentorScopeMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorScopeMetricsCopyWith<_MentorScopeMetrics> get copyWith => __$MentorScopeMetricsCopyWithImpl<_MentorScopeMetrics>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorScopeMetrics&&(identical(other.totalLearners, totalLearners) || other.totalLearners == totalLearners)&&(identical(other.activeLearners, activeLearners) || other.activeLearners == activeLearners)&&(identical(other.upcomingSessions, upcomingSessions) || other.upcomingSessions == upcomingSessions)&&(identical(other.completedSessions, completedSessions) || other.completedSessions == completedSessions)&&(identical(other.pendingTasks, pendingTasks) || other.pendingTasks == pendingTasks)&&(identical(other.circles, circles) || other.circles == circles)&&(identical(other.openOpportunities, openOpportunities) || other.openOpportunities == openOpportunities)&&(identical(other.igTasks, igTasks) || other.igTasks == igTasks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalLearners,activeLearners,upcomingSessions,completedSessions,pendingTasks,circles,openOpportunities,igTasks);
}

@override
String toString() {
    return 'MentorScopeMetrics(totalLearners: $totalLearners, activeLearners: $activeLearners, upcomingSessions: $upcomingSessions, completedSessions: $completedSessions, pendingTasks: $pendingTasks, circles: $circles, openOpportunities: $openOpportunities, igTasks: $igTasks)';
}


}

/// @nodoc
abstract mixin class _$MentorScopeMetricsCopyWith<$Res> implements $MentorScopeMetricsCopyWith<$Res> {
  factory _$MentorScopeMetricsCopyWith(_MentorScopeMetrics value, $Res Function(_MentorScopeMetrics) _then) = __$MentorScopeMetricsCopyWithImpl;
@override @useResult
$Res call({
 int totalLearners, int activeLearners, int upcomingSessions, int completedSessions, int pendingTasks, int? circles, int openOpportunities, int igTasks
});




}
/// @nodoc
class __$MentorScopeMetricsCopyWithImpl<$Res>
    implements _$MentorScopeMetricsCopyWith<$Res> {
  __$MentorScopeMetricsCopyWithImpl(this._self, this._then);

  final _MentorScopeMetrics _self;
  final $Res Function(_MentorScopeMetrics) _then;

/// Create a copy of MentorScopeMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalLearners = null,Object? activeLearners = null,Object? upcomingSessions = null,Object? completedSessions = null,Object? pendingTasks = null,Object? circles = freezed,Object? openOpportunities = null,Object? igTasks = null,}) {
  return _then(_MentorScopeMetrics(
totalLearners: null == totalLearners ? _self.totalLearners : totalLearners // ignore: cast_nullable_to_non_nullable
as int,activeLearners: null == activeLearners ? _self.activeLearners : activeLearners // ignore: cast_nullable_to_non_nullable
as int,upcomingSessions: null == upcomingSessions ? _self.upcomingSessions : upcomingSessions // ignore: cast_nullable_to_non_nullable
as int,completedSessions: null == completedSessions ? _self.completedSessions : completedSessions // ignore: cast_nullable_to_non_nullable
as int,pendingTasks: null == pendingTasks ? _self.pendingTasks : pendingTasks // ignore: cast_nullable_to_non_nullable
as int,circles: freezed == circles ? _self.circles : circles // ignore: cast_nullable_to_non_nullable
as int?,openOpportunities: null == openOpportunities ? _self.openOpportunities : openOpportunities // ignore: cast_nullable_to_non_nullable
as int,igTasks: null == igTasks ? _self.igTasks : igTasks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
