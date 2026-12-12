// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_task_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminTaskFilter {

 String get search; TaskStatusFilter get status; TaskSource? get source;
/// Create a copy of AdminTaskFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminTaskFilterCopyWith<AdminTaskFilter> get copyWith => _$AdminTaskFilterCopyWithImpl<AdminTaskFilter>(this as AdminTaskFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminTaskFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminTaskFilter&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.source, _this.source) || other.source == _this.source));
}


@override
int get hashCode {
  final _this = this as AdminTaskFilter;
  return Object.hash(runtimeType,_this.search,_this.status,_this.source);
}

@override
String toString() {
  final _this = this as AdminTaskFilter;
  return 'AdminTaskFilter(search: ${_this.search}, status: ${_this.status}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $AdminTaskFilterCopyWith<$Res>  {
  factory $AdminTaskFilterCopyWith(AdminTaskFilter value, $Res Function(AdminTaskFilter) _then) = _$AdminTaskFilterCopyWithImpl;
@useResult
$Res call({
 String search, TaskStatusFilter status, TaskSource? source
});




}
/// @nodoc
class _$AdminTaskFilterCopyWithImpl<$Res>
    implements $AdminTaskFilterCopyWith<$Res> {
  _$AdminTaskFilterCopyWithImpl(this._self, this._then);

  final AdminTaskFilter _self;
  final $Res Function(AdminTaskFilter) _then;

/// Create a copy of AdminTaskFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? status = null,Object? source = freezed,}) {
  return _then(AdminTaskFilter(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatusFilter,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as TaskSource?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminTaskFilter].
extension AdminTaskFilterPatterns on AdminTaskFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminTaskFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminTaskFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminTaskFilter value)  $default,){
final _that = this;
switch (_that) {
case _AdminTaskFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminTaskFilter value)?  $default,){
final _that = this;
switch (_that) {
case _AdminTaskFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  TaskStatusFilter status,  TaskSource? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminTaskFilter() when $default != null:
return $default(_that.search,_that.status,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  TaskStatusFilter status,  TaskSource? source)  $default,) {final _that = this;
switch (_that) {
case _AdminTaskFilter():
return $default(_that.search,_that.status,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  TaskStatusFilter status,  TaskSource? source)?  $default,) {final _that = this;
switch (_that) {
case _AdminTaskFilter() when $default != null:
return $default(_that.search,_that.status,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _AdminTaskFilter extends AdminTaskFilter {
  const _AdminTaskFilter({this.search = '', this.status = TaskStatusFilter.all, this.source}): super._();
  

@override@JsonKey() final  String search;
@override@JsonKey() final  TaskStatusFilter status;
@override final  TaskSource? source;

/// Create a copy of AdminTaskFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminTaskFilterCopyWith<_AdminTaskFilter> get copyWith => __$AdminTaskFilterCopyWithImpl<_AdminTaskFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminTaskFilter&&(identical(other.search, search) || other.search == search)&&(identical(other.status, status) || other.status == status)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search,status,source);
}

@override
String toString() {
    return 'AdminTaskFilter(search: $search, status: $status, source: $source)';
}


}

/// @nodoc
abstract mixin class _$AdminTaskFilterCopyWith<$Res> implements $AdminTaskFilterCopyWith<$Res> {
  factory _$AdminTaskFilterCopyWith(_AdminTaskFilter value, $Res Function(_AdminTaskFilter) _then) = __$AdminTaskFilterCopyWithImpl;
@override @useResult
$Res call({
 String search, TaskStatusFilter status, TaskSource? source
});




}
/// @nodoc
class __$AdminTaskFilterCopyWithImpl<$Res>
    implements _$AdminTaskFilterCopyWith<$Res> {
  __$AdminTaskFilterCopyWithImpl(this._self, this._then);

  final _AdminTaskFilter _self;
  final $Res Function(_AdminTaskFilter) _then;

/// Create a copy of AdminTaskFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? status = null,Object? source = freezed,}) {
  return _then(_AdminTaskFilter(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatusFilter,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as TaskSource?,
  ));
}


}

// dart format on
