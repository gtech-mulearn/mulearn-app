// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_log_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ErrorLogEntry {

 String get id;/// When it happened (UTC), newest first.
 List<DateTime> get occurrences;/// The exception's class ("KeyError").
 String? get type; String? get message;/// "GET", "POST"…
 String? get method;/// The request path ("/api/v1/dashboard/user/").
 String? get path;/// The newest traceback.
 String? get traceback;
/// Create a copy of ErrorLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorLogEntryCopyWith<ErrorLogEntry> get copyWith => _$ErrorLogEntryCopyWithImpl<ErrorLogEntry>(this as ErrorLogEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ErrorLogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorLogEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.occurrences, _this.occurrences)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.traceback, _this.traceback) || other.traceback == _this.traceback));
}


@override
int get hashCode {
  final _this = this as ErrorLogEntry;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.occurrences),_this.type,_this.message,_this.method,_this.path,_this.traceback);
}

@override
String toString() {
  final _this = this as ErrorLogEntry;
  return 'ErrorLogEntry(id: ${_this.id}, occurrences: ${_this.occurrences}, type: ${_this.type}, message: ${_this.message}, method: ${_this.method}, path: ${_this.path}, traceback: ${_this.traceback})';
}


}

/// @nodoc
abstract mixin class $ErrorLogEntryCopyWith<$Res>  {
  factory $ErrorLogEntryCopyWith(ErrorLogEntry value, $Res Function(ErrorLogEntry) _then) = _$ErrorLogEntryCopyWithImpl;
@useResult
$Res call({
 String id, List<DateTime> occurrences, String? type, String? message, String? method, String? path, String? traceback
});




}
/// @nodoc
class _$ErrorLogEntryCopyWithImpl<$Res>
    implements $ErrorLogEntryCopyWith<$Res> {
  _$ErrorLogEntryCopyWithImpl(this._self, this._then);

  final ErrorLogEntry _self;
  final $Res Function(ErrorLogEntry) _then;

/// Create a copy of ErrorLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? occurrences = null,Object? type = freezed,Object? message = freezed,Object? method = freezed,Object? path = freezed,Object? traceback = freezed,}) {
  return _then(ErrorLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,occurrences: null == occurrences ? _self.occurrences : occurrences // ignore: cast_nullable_to_non_nullable
as List<DateTime>,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,traceback: freezed == traceback ? _self.traceback : traceback // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorLogEntry].
extension ErrorLogEntryPatterns on ErrorLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _ErrorLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<DateTime> occurrences,  String? type,  String? message,  String? method,  String? path,  String? traceback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorLogEntry() when $default != null:
return $default(_that.id,_that.occurrences,_that.type,_that.message,_that.method,_that.path,_that.traceback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<DateTime> occurrences,  String? type,  String? message,  String? method,  String? path,  String? traceback)  $default,) {final _that = this;
switch (_that) {
case _ErrorLogEntry():
return $default(_that.id,_that.occurrences,_that.type,_that.message,_that.method,_that.path,_that.traceback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<DateTime> occurrences,  String? type,  String? message,  String? method,  String? path,  String? traceback)?  $default,) {final _that = this;
switch (_that) {
case _ErrorLogEntry() when $default != null:
return $default(_that.id,_that.occurrences,_that.type,_that.message,_that.method,_that.path,_that.traceback);case _:
  return null;

}
}

}

/// @nodoc


class _ErrorLogEntry extends ErrorLogEntry {
  const _ErrorLogEntry({required this.id, required  List<DateTime> occurrences, this.type, this.message, this.method, this.path, this.traceback}): _occurrences = occurrences,super._();
  

@override final  String id;
/// When it happened (UTC), newest first.
 final  List<DateTime> _occurrences;
/// When it happened (UTC), newest first.
@override List<DateTime> get occurrences {
  if (_occurrences is EqualUnmodifiableListView) return _occurrences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_occurrences);
}

/// The exception's class ("KeyError").
@override final  String? type;
@override final  String? message;
/// "GET", "POST"…
@override final  String? method;
/// The request path ("/api/v1/dashboard/user/").
@override final  String? path;
/// The newest traceback.
@override final  String? traceback;

/// Create a copy of ErrorLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorLogEntryCopyWith<_ErrorLogEntry> get copyWith => __$ErrorLogEntryCopyWithImpl<_ErrorLogEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorLogEntry&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.occurrences, _occurrences)&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&(identical(other.method, method) || other.method == method)&&(identical(other.path, path) || other.path == path)&&(identical(other.traceback, traceback) || other.traceback == traceback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_occurrences),type,message,method,path,traceback);
}

@override
String toString() {
    return 'ErrorLogEntry(id: $id, occurrences: $occurrences, type: $type, message: $message, method: $method, path: $path, traceback: $traceback)';
}


}

/// @nodoc
abstract mixin class _$ErrorLogEntryCopyWith<$Res> implements $ErrorLogEntryCopyWith<$Res> {
  factory _$ErrorLogEntryCopyWith(_ErrorLogEntry value, $Res Function(_ErrorLogEntry) _then) = __$ErrorLogEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, List<DateTime> occurrences, String? type, String? message, String? method, String? path, String? traceback
});




}
/// @nodoc
class __$ErrorLogEntryCopyWithImpl<$Res>
    implements _$ErrorLogEntryCopyWith<$Res> {
  __$ErrorLogEntryCopyWithImpl(this._self, this._then);

  final _ErrorLogEntry _self;
  final $Res Function(_ErrorLogEntry) _then;

/// Create a copy of ErrorLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? occurrences = null,Object? type = freezed,Object? message = freezed,Object? method = freezed,Object? path = freezed,Object? traceback = freezed,}) {
  return _then(_ErrorLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,occurrences: null == occurrences ? _self._occurrences : occurrences // ignore: cast_nullable_to_non_nullable
as List<DateTime>,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,traceback: freezed == traceback ? _self.traceback : traceback // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
