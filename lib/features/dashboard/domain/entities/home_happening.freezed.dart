// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_happening.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpcomingEvent {

 String get id; String get title; DateTime get startsAt;/// `global`, `campus`, `ig`, `campus_ig` or `company`.
 String get scope;/// The IG cluster it's for (`coder`, `maker`, …), lower case.
 String? get cluster; String? get organiserCampusId; String? get organiserIgId; String? get organiserIgName;/// "Online", or the city.
 String? get place;
/// Create a copy of UpcomingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingEventCopyWith<UpcomingEvent> get copyWith => _$UpcomingEventCopyWithImpl<UpcomingEvent>(this as UpcomingEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UpcomingEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.cluster, _this.cluster) || other.cluster == _this.cluster)&&(identical(other.organiserCampusId, _this.organiserCampusId) || other.organiserCampusId == _this.organiserCampusId)&&(identical(other.organiserIgId, _this.organiserIgId) || other.organiserIgId == _this.organiserIgId)&&(identical(other.organiserIgName, _this.organiserIgName) || other.organiserIgName == _this.organiserIgName)&&(identical(other.place, _this.place) || other.place == _this.place));
}


@override
int get hashCode {
  final _this = this as UpcomingEvent;
  return Object.hash(runtimeType,_this.id,_this.title,_this.startsAt,_this.scope,_this.cluster,_this.organiserCampusId,_this.organiserIgId,_this.organiserIgName,_this.place);
}

@override
String toString() {
  final _this = this as UpcomingEvent;
  return 'UpcomingEvent(id: ${_this.id}, title: ${_this.title}, startsAt: ${_this.startsAt}, scope: ${_this.scope}, cluster: ${_this.cluster}, organiserCampusId: ${_this.organiserCampusId}, organiserIgId: ${_this.organiserIgId}, organiserIgName: ${_this.organiserIgName}, place: ${_this.place})';
}


}

/// @nodoc
abstract mixin class $UpcomingEventCopyWith<$Res>  {
  factory $UpcomingEventCopyWith(UpcomingEvent value, $Res Function(UpcomingEvent) _then) = _$UpcomingEventCopyWithImpl;
@useResult
$Res call({
 String id, String title, DateTime startsAt, String scope, String? cluster, String? organiserCampusId, String? organiserIgId, String? organiserIgName, String? place
});




}
/// @nodoc
class _$UpcomingEventCopyWithImpl<$Res>
    implements $UpcomingEventCopyWith<$Res> {
  _$UpcomingEventCopyWithImpl(this._self, this._then);

  final UpcomingEvent _self;
  final $Res Function(UpcomingEvent) _then;

/// Create a copy of UpcomingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? startsAt = null,Object? scope = null,Object? cluster = freezed,Object? organiserCampusId = freezed,Object? organiserIgId = freezed,Object? organiserIgName = freezed,Object? place = freezed,}) {
  return _then(UpcomingEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,cluster: freezed == cluster ? _self.cluster : cluster // ignore: cast_nullable_to_non_nullable
as String?,organiserCampusId: freezed == organiserCampusId ? _self.organiserCampusId : organiserCampusId // ignore: cast_nullable_to_non_nullable
as String?,organiserIgId: freezed == organiserIgId ? _self.organiserIgId : organiserIgId // ignore: cast_nullable_to_non_nullable
as String?,organiserIgName: freezed == organiserIgName ? _self.organiserIgName : organiserIgName // ignore: cast_nullable_to_non_nullable
as String?,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpcomingEvent].
extension UpcomingEventPatterns on UpcomingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingEvent value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingEvent value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  DateTime startsAt,  String scope,  String? cluster,  String? organiserCampusId,  String? organiserIgId,  String? organiserIgName,  String? place)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingEvent() when $default != null:
return $default(_that.id,_that.title,_that.startsAt,_that.scope,_that.cluster,_that.organiserCampusId,_that.organiserIgId,_that.organiserIgName,_that.place);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  DateTime startsAt,  String scope,  String? cluster,  String? organiserCampusId,  String? organiserIgId,  String? organiserIgName,  String? place)  $default,) {final _that = this;
switch (_that) {
case _UpcomingEvent():
return $default(_that.id,_that.title,_that.startsAt,_that.scope,_that.cluster,_that.organiserCampusId,_that.organiserIgId,_that.organiserIgName,_that.place);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  DateTime startsAt,  String scope,  String? cluster,  String? organiserCampusId,  String? organiserIgId,  String? organiserIgName,  String? place)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingEvent() when $default != null:
return $default(_that.id,_that.title,_that.startsAt,_that.scope,_that.cluster,_that.organiserCampusId,_that.organiserIgId,_that.organiserIgName,_that.place);case _:
  return null;

}
}

}

/// @nodoc


class _UpcomingEvent implements UpcomingEvent {
  const _UpcomingEvent({required this.id, required this.title, required this.startsAt, required this.scope, this.cluster, this.organiserCampusId, this.organiserIgId, this.organiserIgName, this.place});
  

@override final  String id;
@override final  String title;
@override final  DateTime startsAt;
/// `global`, `campus`, `ig`, `campus_ig` or `company`.
@override final  String scope;
/// The IG cluster it's for (`coder`, `maker`, …), lower case.
@override final  String? cluster;
@override final  String? organiserCampusId;
@override final  String? organiserIgId;
@override final  String? organiserIgName;
/// "Online", or the city.
@override final  String? place;

/// Create a copy of UpcomingEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingEventCopyWith<_UpcomingEvent> get copyWith => __$UpcomingEventCopyWithImpl<_UpcomingEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.cluster, cluster) || other.cluster == cluster)&&(identical(other.organiserCampusId, organiserCampusId) || other.organiserCampusId == organiserCampusId)&&(identical(other.organiserIgId, organiserIgId) || other.organiserIgId == organiserIgId)&&(identical(other.organiserIgName, organiserIgName) || other.organiserIgName == organiserIgName)&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,startsAt,scope,cluster,organiserCampusId,organiserIgId,organiserIgName,place);
}

@override
String toString() {
    return 'UpcomingEvent(id: $id, title: $title, startsAt: $startsAt, scope: $scope, cluster: $cluster, organiserCampusId: $organiserCampusId, organiserIgId: $organiserIgId, organiserIgName: $organiserIgName, place: $place)';
}


}

/// @nodoc
abstract mixin class _$UpcomingEventCopyWith<$Res> implements $UpcomingEventCopyWith<$Res> {
  factory _$UpcomingEventCopyWith(_UpcomingEvent value, $Res Function(_UpcomingEvent) _then) = __$UpcomingEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, DateTime startsAt, String scope, String? cluster, String? organiserCampusId, String? organiserIgId, String? organiserIgName, String? place
});




}
/// @nodoc
class __$UpcomingEventCopyWithImpl<$Res>
    implements _$UpcomingEventCopyWith<$Res> {
  __$UpcomingEventCopyWithImpl(this._self, this._then);

  final _UpcomingEvent _self;
  final $Res Function(_UpcomingEvent) _then;

/// Create a copy of UpcomingEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? startsAt = null,Object? scope = null,Object? cluster = freezed,Object? organiserCampusId = freezed,Object? organiserIgId = freezed,Object? organiserIgName = freezed,Object? place = freezed,}) {
  return _then(_UpcomingEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,cluster: freezed == cluster ? _self.cluster : cluster // ignore: cast_nullable_to_non_nullable
as String?,organiserCampusId: freezed == organiserCampusId ? _self.organiserCampusId : organiserCampusId // ignore: cast_nullable_to_non_nullable
as String?,organiserIgId: freezed == organiserIgId ? _self.organiserIgId : organiserIgId // ignore: cast_nullable_to_non_nullable
as String?,organiserIgName: freezed == organiserIgName ? _self.organiserIgName : organiserIgName // ignore: cast_nullable_to_non_nullable
as String?,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$UpcomingEpisode {

 String get id; String get title; DateTime get startsAt; List<String> get interestGroups;/// False when only the day was announced: [startsAt] is then midnight
/// and no time should be shown.
 bool get hasTime;
/// Create a copy of UpcomingEpisode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingEpisodeCopyWith<UpcomingEpisode> get copyWith => _$UpcomingEpisodeCopyWithImpl<UpcomingEpisode>(this as UpcomingEpisode, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UpcomingEpisode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingEpisode&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&const DeepCollectionEquality().equals(other.interestGroups, _this.interestGroups)&&(identical(other.hasTime, _this.hasTime) || other.hasTime == _this.hasTime));
}


@override
int get hashCode {
  final _this = this as UpcomingEpisode;
  return Object.hash(runtimeType,_this.id,_this.title,_this.startsAt,const DeepCollectionEquality().hash(_this.interestGroups),_this.hasTime);
}

@override
String toString() {
  final _this = this as UpcomingEpisode;
  return 'UpcomingEpisode(id: ${_this.id}, title: ${_this.title}, startsAt: ${_this.startsAt}, interestGroups: ${_this.interestGroups}, hasTime: ${_this.hasTime})';
}


}

/// @nodoc
abstract mixin class $UpcomingEpisodeCopyWith<$Res>  {
  factory $UpcomingEpisodeCopyWith(UpcomingEpisode value, $Res Function(UpcomingEpisode) _then) = _$UpcomingEpisodeCopyWithImpl;
@useResult
$Res call({
 String id, String title, DateTime startsAt, List<String> interestGroups, bool hasTime
});




}
/// @nodoc
class _$UpcomingEpisodeCopyWithImpl<$Res>
    implements $UpcomingEpisodeCopyWith<$Res> {
  _$UpcomingEpisodeCopyWithImpl(this._self, this._then);

  final UpcomingEpisode _self;
  final $Res Function(UpcomingEpisode) _then;

/// Create a copy of UpcomingEpisode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? startsAt = null,Object? interestGroups = null,Object? hasTime = null,}) {
  return _then(UpcomingEpisode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,interestGroups: null == interestGroups ? _self.interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<String>,hasTime: null == hasTime ? _self.hasTime : hasTime // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UpcomingEpisode].
extension UpcomingEpisodePatterns on UpcomingEpisode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingEpisode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingEpisode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingEpisode value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingEpisode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingEpisode value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingEpisode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  DateTime startsAt,  List<String> interestGroups,  bool hasTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingEpisode() when $default != null:
return $default(_that.id,_that.title,_that.startsAt,_that.interestGroups,_that.hasTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  DateTime startsAt,  List<String> interestGroups,  bool hasTime)  $default,) {final _that = this;
switch (_that) {
case _UpcomingEpisode():
return $default(_that.id,_that.title,_that.startsAt,_that.interestGroups,_that.hasTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  DateTime startsAt,  List<String> interestGroups,  bool hasTime)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingEpisode() when $default != null:
return $default(_that.id,_that.title,_that.startsAt,_that.interestGroups,_that.hasTime);case _:
  return null;

}
}

}

/// @nodoc


class _UpcomingEpisode implements UpcomingEpisode {
  const _UpcomingEpisode({required this.id, required this.title, required this.startsAt,  List<String> interestGroups = const <String>[], this.hasTime = true}): _interestGroups = interestGroups;
  

@override final  String id;
@override final  String title;
@override final  DateTime startsAt;
 final  List<String> _interestGroups;
@override@JsonKey() List<String> get interestGroups {
  if (_interestGroups is EqualUnmodifiableListView) return _interestGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interestGroups);
}

/// False when only the day was announced: [startsAt] is then midnight
/// and no time should be shown.
@override@JsonKey() final  bool hasTime;

/// Create a copy of UpcomingEpisode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingEpisodeCopyWith<_UpcomingEpisode> get copyWith => __$UpcomingEpisodeCopyWithImpl<_UpcomingEpisode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingEpisode&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&const DeepCollectionEquality().equals(other.interestGroups, _interestGroups)&&(identical(other.hasTime, hasTime) || other.hasTime == hasTime));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,startsAt,const DeepCollectionEquality().hash(_interestGroups),hasTime);
}

@override
String toString() {
    return 'UpcomingEpisode(id: $id, title: $title, startsAt: $startsAt, interestGroups: $interestGroups, hasTime: $hasTime)';
}


}

/// @nodoc
abstract mixin class _$UpcomingEpisodeCopyWith<$Res> implements $UpcomingEpisodeCopyWith<$Res> {
  factory _$UpcomingEpisodeCopyWith(_UpcomingEpisode value, $Res Function(_UpcomingEpisode) _then) = __$UpcomingEpisodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, DateTime startsAt, List<String> interestGroups, bool hasTime
});




}
/// @nodoc
class __$UpcomingEpisodeCopyWithImpl<$Res>
    implements _$UpcomingEpisodeCopyWith<$Res> {
  __$UpcomingEpisodeCopyWithImpl(this._self, this._then);

  final _UpcomingEpisode _self;
  final $Res Function(_UpcomingEpisode) _then;

/// Create a copy of UpcomingEpisode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? startsAt = null,Object? interestGroups = null,Object? hasTime = null,}) {
  return _then(_UpcomingEpisode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,interestGroups: null == interestGroups ? _self._interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<String>,hasTime: null == hasTime ? _self.hasTime : hasTime // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$HomeHappening {

 String get id; HomeHappeningKind get kind; String get title; DateTime get startsAt;/// False when only the day is known (see [UpcomingEpisode.hasTime]).
 bool get hasTime; String? get place;/// The group or cluster it was picked for, e.g. "Web Development".
 String? get because;
/// Create a copy of HomeHappening
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeHappeningCopyWith<HomeHappening> get copyWith => _$HomeHappeningCopyWithImpl<HomeHappening>(this as HomeHappening, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeHappening;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeHappening&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.hasTime, _this.hasTime) || other.hasTime == _this.hasTime)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.because, _this.because) || other.because == _this.because));
}


@override
int get hashCode {
  final _this = this as HomeHappening;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.title,_this.startsAt,_this.hasTime,_this.place,_this.because);
}

@override
String toString() {
  final _this = this as HomeHappening;
  return 'HomeHappening(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, startsAt: ${_this.startsAt}, hasTime: ${_this.hasTime}, place: ${_this.place}, because: ${_this.because})';
}


}

/// @nodoc
abstract mixin class $HomeHappeningCopyWith<$Res>  {
  factory $HomeHappeningCopyWith(HomeHappening value, $Res Function(HomeHappening) _then) = _$HomeHappeningCopyWithImpl;
@useResult
$Res call({
 String id, HomeHappeningKind kind, String title, DateTime startsAt, bool hasTime, String? place, String? because
});




}
/// @nodoc
class _$HomeHappeningCopyWithImpl<$Res>
    implements $HomeHappeningCopyWith<$Res> {
  _$HomeHappeningCopyWithImpl(this._self, this._then);

  final HomeHappening _self;
  final $Res Function(HomeHappening) _then;

/// Create a copy of HomeHappening
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? startsAt = null,Object? hasTime = null,Object? place = freezed,Object? because = freezed,}) {
  return _then(HomeHappening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as HomeHappeningKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,hasTime: null == hasTime ? _self.hasTime : hasTime // ignore: cast_nullable_to_non_nullable
as bool,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,because: freezed == because ? _self.because : because // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeHappening].
extension HomeHappeningPatterns on HomeHappening {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeHappening value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeHappening() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeHappening value)  $default,){
final _that = this;
switch (_that) {
case _HomeHappening():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeHappening value)?  $default,){
final _that = this;
switch (_that) {
case _HomeHappening() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  HomeHappeningKind kind,  String title,  DateTime startsAt,  bool hasTime,  String? place,  String? because)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeHappening() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.startsAt,_that.hasTime,_that.place,_that.because);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  HomeHappeningKind kind,  String title,  DateTime startsAt,  bool hasTime,  String? place,  String? because)  $default,) {final _that = this;
switch (_that) {
case _HomeHappening():
return $default(_that.id,_that.kind,_that.title,_that.startsAt,_that.hasTime,_that.place,_that.because);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  HomeHappeningKind kind,  String title,  DateTime startsAt,  bool hasTime,  String? place,  String? because)?  $default,) {final _that = this;
switch (_that) {
case _HomeHappening() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.startsAt,_that.hasTime,_that.place,_that.because);case _:
  return null;

}
}

}

/// @nodoc


class _HomeHappening implements HomeHappening {
  const _HomeHappening({required this.id, required this.kind, required this.title, required this.startsAt, this.hasTime = true, this.place, this.because});
  

@override final  String id;
@override final  HomeHappeningKind kind;
@override final  String title;
@override final  DateTime startsAt;
/// False when only the day is known (see [UpcomingEpisode.hasTime]).
@override@JsonKey() final  bool hasTime;
@override final  String? place;
/// The group or cluster it was picked for, e.g. "Web Development".
@override final  String? because;

/// Create a copy of HomeHappening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeHappeningCopyWith<_HomeHappening> get copyWith => __$HomeHappeningCopyWithImpl<_HomeHappening>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeHappening&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.hasTime, hasTime) || other.hasTime == hasTime)&&(identical(other.place, place) || other.place == place)&&(identical(other.because, because) || other.because == because));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,title,startsAt,hasTime,place,because);
}

@override
String toString() {
    return 'HomeHappening(id: $id, kind: $kind, title: $title, startsAt: $startsAt, hasTime: $hasTime, place: $place, because: $because)';
}


}

/// @nodoc
abstract mixin class _$HomeHappeningCopyWith<$Res> implements $HomeHappeningCopyWith<$Res> {
  factory _$HomeHappeningCopyWith(_HomeHappening value, $Res Function(_HomeHappening) _then) = __$HomeHappeningCopyWithImpl;
@override @useResult
$Res call({
 String id, HomeHappeningKind kind, String title, DateTime startsAt, bool hasTime, String? place, String? because
});




}
/// @nodoc
class __$HomeHappeningCopyWithImpl<$Res>
    implements _$HomeHappeningCopyWith<$Res> {
  __$HomeHappeningCopyWithImpl(this._self, this._then);

  final _HomeHappening _self;
  final $Res Function(_HomeHappening) _then;

/// Create a copy of HomeHappening
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? startsAt = null,Object? hasTime = null,Object? place = freezed,Object? because = freezed,}) {
  return _then(_HomeHappening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as HomeHappeningKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,hasTime: null == hasTime ? _self.hasTime : hasTime // ignore: cast_nullable_to_non_nullable
as bool,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,because: freezed == because ? _self.because : because // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
