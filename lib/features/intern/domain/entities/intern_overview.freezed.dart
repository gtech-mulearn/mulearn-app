// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternOverview {

/// Karma earned as an intern, in every team they were in.
 int get karma; int get completedTasks; InternTeam? get team;/// Null for a status the app doesn't know.
 InternStatus? get status;/// The day they were first added to a team. The internship itself can
/// start later; the backend doesn't send that day.
 DateTime? get addedOn;
/// Create a copy of InternOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternOverviewCopyWith<InternOverview> get copyWith => _$InternOverviewCopyWithImpl<InternOverview>(this as InternOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InternOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternOverview&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.completedTasks, _this.completedTasks) || other.completedTasks == _this.completedTasks)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.addedOn, _this.addedOn) || other.addedOn == _this.addedOn));
}


@override
int get hashCode {
  final _this = this as InternOverview;
  return Object.hash(runtimeType,_this.karma,_this.completedTasks,_this.team,_this.status,_this.addedOn);
}

@override
String toString() {
  final _this = this as InternOverview;
  return 'InternOverview(karma: ${_this.karma}, completedTasks: ${_this.completedTasks}, team: ${_this.team}, status: ${_this.status}, addedOn: ${_this.addedOn})';
}


}

/// @nodoc
abstract mixin class $InternOverviewCopyWith<$Res>  {
  factory $InternOverviewCopyWith(InternOverview value, $Res Function(InternOverview) _then) = _$InternOverviewCopyWithImpl;
@useResult
$Res call({
 int karma, int completedTasks, InternTeam? team, InternStatus? status, DateTime? addedOn
});


$InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class _$InternOverviewCopyWithImpl<$Res>
    implements $InternOverviewCopyWith<$Res> {
  _$InternOverviewCopyWithImpl(this._self, this._then);

  final InternOverview _self;
  final $Res Function(InternOverview) _then;

/// Create a copy of InternOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? karma = null,Object? completedTasks = null,Object? team = freezed,Object? status = freezed,Object? addedOn = freezed,}) {
  return _then(InternOverview(
karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,completedTasks: null == completedTasks ? _self.completedTasks : completedTasks // ignore: cast_nullable_to_non_nullable
as int,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternStatus?,addedOn: freezed == addedOn ? _self.addedOn : addedOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of InternOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}


/// Adds pattern-matching-related methods to [InternOverview].
extension InternOverviewPatterns on InternOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternOverview value)  $default,){
final _that = this;
switch (_that) {
case _InternOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternOverview value)?  $default,){
final _that = this;
switch (_that) {
case _InternOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int karma,  int completedTasks,  InternTeam? team,  InternStatus? status,  DateTime? addedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternOverview() when $default != null:
return $default(_that.karma,_that.completedTasks,_that.team,_that.status,_that.addedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int karma,  int completedTasks,  InternTeam? team,  InternStatus? status,  DateTime? addedOn)  $default,) {final _that = this;
switch (_that) {
case _InternOverview():
return $default(_that.karma,_that.completedTasks,_that.team,_that.status,_that.addedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int karma,  int completedTasks,  InternTeam? team,  InternStatus? status,  DateTime? addedOn)?  $default,) {final _that = this;
switch (_that) {
case _InternOverview() when $default != null:
return $default(_that.karma,_that.completedTasks,_that.team,_that.status,_that.addedOn);case _:
  return null;

}
}

}

/// @nodoc


class _InternOverview implements InternOverview {
  const _InternOverview({required this.karma, required this.completedTasks, this.team, this.status, this.addedOn});
  

/// Karma earned as an intern, in every team they were in.
@override final  int karma;
@override final  int completedTasks;
@override final  InternTeam? team;
/// Null for a status the app doesn't know.
@override final  InternStatus? status;
/// The day they were first added to a team. The internship itself can
/// start later; the backend doesn't send that day.
@override final  DateTime? addedOn;

/// Create a copy of InternOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternOverviewCopyWith<_InternOverview> get copyWith => __$InternOverviewCopyWithImpl<_InternOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternOverview&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.completedTasks, completedTasks) || other.completedTasks == completedTasks)&&(identical(other.team, team) || other.team == team)&&(identical(other.status, status) || other.status == status)&&(identical(other.addedOn, addedOn) || other.addedOn == addedOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,karma,completedTasks,team,status,addedOn);
}

@override
String toString() {
    return 'InternOverview(karma: $karma, completedTasks: $completedTasks, team: $team, status: $status, addedOn: $addedOn)';
}


}

/// @nodoc
abstract mixin class _$InternOverviewCopyWith<$Res> implements $InternOverviewCopyWith<$Res> {
  factory _$InternOverviewCopyWith(_InternOverview value, $Res Function(_InternOverview) _then) = __$InternOverviewCopyWithImpl;
@override @useResult
$Res call({
 int karma, int completedTasks, InternTeam? team, InternStatus? status, DateTime? addedOn
});


@override $InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class __$InternOverviewCopyWithImpl<$Res>
    implements _$InternOverviewCopyWith<$Res> {
  __$InternOverviewCopyWithImpl(this._self, this._then);

  final _InternOverview _self;
  final $Res Function(_InternOverview) _then;

/// Create a copy of InternOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? karma = null,Object? completedTasks = null,Object? team = freezed,Object? status = freezed,Object? addedOn = freezed,}) {
  return _then(_InternOverview(
karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,completedTasks: null == completedTasks ? _self.completedTasks : completedTasks // ignore: cast_nullable_to_non_nullable
as int,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternStatus?,addedOn: freezed == addedOn ? _self.addedOn : addedOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of InternOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}

// dart format on
