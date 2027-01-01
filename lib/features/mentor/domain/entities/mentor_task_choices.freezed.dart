// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_task_choices.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MentorTaskChoices {

 List<MentorChoice> get interestGroups; List<MentorChoice> get types; List<MentorChoice> get levels; List<MentorChoice> get skills;
/// Create a copy of MentorTaskChoices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorTaskChoicesCopyWith<MentorTaskChoices> get copyWith => _$MentorTaskChoicesCopyWithImpl<MentorTaskChoices>(this as MentorTaskChoices, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorTaskChoices;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorTaskChoices&&const DeepCollectionEquality().equals(other.interestGroups, _this.interestGroups)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&const DeepCollectionEquality().equals(other.skills, _this.skills));
}


@override
int get hashCode {
  final _this = this as MentorTaskChoices;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.interestGroups),const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.levels),const DeepCollectionEquality().hash(_this.skills));
}

@override
String toString() {
  final _this = this as MentorTaskChoices;
  return 'MentorTaskChoices(interestGroups: ${_this.interestGroups}, types: ${_this.types}, levels: ${_this.levels}, skills: ${_this.skills})';
}


}

/// @nodoc
abstract mixin class $MentorTaskChoicesCopyWith<$Res>  {
  factory $MentorTaskChoicesCopyWith(MentorTaskChoices value, $Res Function(MentorTaskChoices) _then) = _$MentorTaskChoicesCopyWithImpl;
@useResult
$Res call({
 List<MentorChoice> interestGroups, List<MentorChoice> types, List<MentorChoice> levels, List<MentorChoice> skills
});




}
/// @nodoc
class _$MentorTaskChoicesCopyWithImpl<$Res>
    implements $MentorTaskChoicesCopyWith<$Res> {
  _$MentorTaskChoicesCopyWithImpl(this._self, this._then);

  final MentorTaskChoices _self;
  final $Res Function(MentorTaskChoices) _then;

/// Create a copy of MentorTaskChoices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? interestGroups = null,Object? types = null,Object? levels = null,Object? skills = null,}) {
  return _then(MentorTaskChoices(
interestGroups: null == interestGroups ? _self.interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorTaskChoices].
extension MentorTaskChoicesPatterns on MentorTaskChoices {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorTaskChoices value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorTaskChoices() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorTaskChoices value)  $default,){
final _that = this;
switch (_that) {
case _MentorTaskChoices():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorTaskChoices value)?  $default,){
final _that = this;
switch (_that) {
case _MentorTaskChoices() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MentorChoice> interestGroups,  List<MentorChoice> types,  List<MentorChoice> levels,  List<MentorChoice> skills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorTaskChoices() when $default != null:
return $default(_that.interestGroups,_that.types,_that.levels,_that.skills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MentorChoice> interestGroups,  List<MentorChoice> types,  List<MentorChoice> levels,  List<MentorChoice> skills)  $default,) {final _that = this;
switch (_that) {
case _MentorTaskChoices():
return $default(_that.interestGroups,_that.types,_that.levels,_that.skills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MentorChoice> interestGroups,  List<MentorChoice> types,  List<MentorChoice> levels,  List<MentorChoice> skills)?  $default,) {final _that = this;
switch (_that) {
case _MentorTaskChoices() when $default != null:
return $default(_that.interestGroups,_that.types,_that.levels,_that.skills);case _:
  return null;

}
}

}

/// @nodoc


class _MentorTaskChoices extends MentorTaskChoices {
  const _MentorTaskChoices({required  List<MentorChoice> interestGroups, required  List<MentorChoice> types, required  List<MentorChoice> levels, required  List<MentorChoice> skills}): _interestGroups = interestGroups,_types = types,_levels = levels,_skills = skills,super._();
  

 final  List<MentorChoice> _interestGroups;
@override List<MentorChoice> get interestGroups {
  if (_interestGroups is EqualUnmodifiableListView) return _interestGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interestGroups);
}

 final  List<MentorChoice> _types;
@override List<MentorChoice> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<MentorChoice> _levels;
@override List<MentorChoice> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

 final  List<MentorChoice> _skills;
@override List<MentorChoice> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}


/// Create a copy of MentorTaskChoices
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorTaskChoicesCopyWith<_MentorTaskChoices> get copyWith => __$MentorTaskChoicesCopyWithImpl<_MentorTaskChoices>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorTaskChoices&&const DeepCollectionEquality().equals(other.interestGroups, _interestGroups)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.levels, _levels)&&const DeepCollectionEquality().equals(other.skills, _skills));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_interestGroups),const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_levels),const DeepCollectionEquality().hash(_skills));
}

@override
String toString() {
    return 'MentorTaskChoices(interestGroups: $interestGroups, types: $types, levels: $levels, skills: $skills)';
}


}

/// @nodoc
abstract mixin class _$MentorTaskChoicesCopyWith<$Res> implements $MentorTaskChoicesCopyWith<$Res> {
  factory _$MentorTaskChoicesCopyWith(_MentorTaskChoices value, $Res Function(_MentorTaskChoices) _then) = __$MentorTaskChoicesCopyWithImpl;
@override @useResult
$Res call({
 List<MentorChoice> interestGroups, List<MentorChoice> types, List<MentorChoice> levels, List<MentorChoice> skills
});




}
/// @nodoc
class __$MentorTaskChoicesCopyWithImpl<$Res>
    implements _$MentorTaskChoicesCopyWith<$Res> {
  __$MentorTaskChoicesCopyWithImpl(this._self, this._then);

  final _MentorTaskChoices _self;
  final $Res Function(_MentorTaskChoices) _then;

/// Create a copy of MentorTaskChoices
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? interestGroups = null,Object? types = null,Object? levels = null,Object? skills = null,}) {
  return _then(_MentorTaskChoices(
interestGroups: null == interestGroups ? _self._interestGroups : interestGroups // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,
  ));
}


}

// dart format on
