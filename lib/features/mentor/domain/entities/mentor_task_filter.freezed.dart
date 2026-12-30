// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_task_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MentorTaskFilter {

 String get search; TaskRequestStatus? get status;
/// Create a copy of MentorTaskFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorTaskFilterCopyWith<MentorTaskFilter> get copyWith => _$MentorTaskFilterCopyWithImpl<MentorTaskFilter>(this as MentorTaskFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorTaskFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorTaskFilter&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as MentorTaskFilter;
  return Object.hash(runtimeType,_this.search,_this.status);
}

@override
String toString() {
  final _this = this as MentorTaskFilter;
  return 'MentorTaskFilter(search: ${_this.search}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $MentorTaskFilterCopyWith<$Res>  {
  factory $MentorTaskFilterCopyWith(MentorTaskFilter value, $Res Function(MentorTaskFilter) _then) = _$MentorTaskFilterCopyWithImpl;
@useResult
$Res call({
 String search, TaskRequestStatus? status
});




}
/// @nodoc
class _$MentorTaskFilterCopyWithImpl<$Res>
    implements $MentorTaskFilterCopyWith<$Res> {
  _$MentorTaskFilterCopyWithImpl(this._self, this._then);

  final MentorTaskFilter _self;
  final $Res Function(MentorTaskFilter) _then;

/// Create a copy of MentorTaskFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? status = freezed,}) {
  return _then(MentorTaskFilter(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskRequestStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorTaskFilter].
extension MentorTaskFilterPatterns on MentorTaskFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorTaskFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorTaskFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorTaskFilter value)  $default,){
final _that = this;
switch (_that) {
case _MentorTaskFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorTaskFilter value)?  $default,){
final _that = this;
switch (_that) {
case _MentorTaskFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  TaskRequestStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorTaskFilter() when $default != null:
return $default(_that.search,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  TaskRequestStatus? status)  $default,) {final _that = this;
switch (_that) {
case _MentorTaskFilter():
return $default(_that.search,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  TaskRequestStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _MentorTaskFilter() when $default != null:
return $default(_that.search,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _MentorTaskFilter extends MentorTaskFilter {
  const _MentorTaskFilter({this.search = '', this.status}): super._();
  

@override@JsonKey() final  String search;
@override final  TaskRequestStatus? status;

/// Create a copy of MentorTaskFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorTaskFilterCopyWith<_MentorTaskFilter> get copyWith => __$MentorTaskFilterCopyWithImpl<_MentorTaskFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorTaskFilter&&(identical(other.search, search) || other.search == search)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search,status);
}

@override
String toString() {
    return 'MentorTaskFilter(search: $search, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MentorTaskFilterCopyWith<$Res> implements $MentorTaskFilterCopyWith<$Res> {
  factory _$MentorTaskFilterCopyWith(_MentorTaskFilter value, $Res Function(_MentorTaskFilter) _then) = __$MentorTaskFilterCopyWithImpl;
@override @useResult
$Res call({
 String search, TaskRequestStatus? status
});




}
/// @nodoc
class __$MentorTaskFilterCopyWithImpl<$Res>
    implements _$MentorTaskFilterCopyWith<$Res> {
  __$MentorTaskFilterCopyWithImpl(this._self, this._then);

  final _MentorTaskFilter _self;
  final $Res Function(_MentorTaskFilter) _then;

/// Create a copy of MentorTaskFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? status = freezed,}) {
  return _then(_MentorTaskFilter(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskRequestStatus?,
  ));
}


}

// dart format on
