// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_log_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ErrorLogEntryDto {

 String get id; List<String> get timestamp; List<String> get type; List<String> get message; List<String> get method; List<String> get path; List<String> get traceback;
/// Create a copy of ErrorLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorLogEntryDtoCopyWith<ErrorLogEntryDto> get copyWith => _$ErrorLogEntryDtoCopyWithImpl<ErrorLogEntryDto>(this as ErrorLogEntryDto, _$identity);

  /// Serializes this ErrorLogEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ErrorLogEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorLogEntryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.timestamp, _this.timestamp)&&const DeepCollectionEquality().equals(other.type, _this.type)&&const DeepCollectionEquality().equals(other.message, _this.message)&&const DeepCollectionEquality().equals(other.method, _this.method)&&const DeepCollectionEquality().equals(other.path, _this.path)&&const DeepCollectionEquality().equals(other.traceback, _this.traceback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ErrorLogEntryDto;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.timestamp),const DeepCollectionEquality().hash(_this.type),const DeepCollectionEquality().hash(_this.message),const DeepCollectionEquality().hash(_this.method),const DeepCollectionEquality().hash(_this.path),const DeepCollectionEquality().hash(_this.traceback));
}

@override
String toString() {
  final _this = this as ErrorLogEntryDto;
  return 'ErrorLogEntryDto(id: ${_this.id}, timestamp: ${_this.timestamp}, type: ${_this.type}, message: ${_this.message}, method: ${_this.method}, path: ${_this.path}, traceback: ${_this.traceback})';
}


}

/// @nodoc
abstract mixin class $ErrorLogEntryDtoCopyWith<$Res>  {
  factory $ErrorLogEntryDtoCopyWith(ErrorLogEntryDto value, $Res Function(ErrorLogEntryDto) _then) = _$ErrorLogEntryDtoCopyWithImpl;
@useResult
$Res call({
 String id, List<String> timestamp, List<String> type, List<String> message, List<String> method, List<String> path, List<String> traceback
});




}
/// @nodoc
class _$ErrorLogEntryDtoCopyWithImpl<$Res>
    implements $ErrorLogEntryDtoCopyWith<$Res> {
  _$ErrorLogEntryDtoCopyWithImpl(this._self, this._then);

  final ErrorLogEntryDto _self;
  final $Res Function(ErrorLogEntryDto) _then;

/// Create a copy of ErrorLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timestamp = null,Object? type = null,Object? message = null,Object? method = null,Object? path = null,Object? traceback = null,}) {
  return _then(ErrorLogEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as List<String>,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as List<String>,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as List<String>,traceback: null == traceback ? _self.traceback : traceback // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorLogEntryDto].
extension ErrorLogEntryDtoPatterns on ErrorLogEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorLogEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorLogEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorLogEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _ErrorLogEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorLogEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorLogEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<String> timestamp,  List<String> type,  List<String> message,  List<String> method,  List<String> path,  List<String> traceback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorLogEntryDto() when $default != null:
return $default(_that.id,_that.timestamp,_that.type,_that.message,_that.method,_that.path,_that.traceback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<String> timestamp,  List<String> type,  List<String> message,  List<String> method,  List<String> path,  List<String> traceback)  $default,) {final _that = this;
switch (_that) {
case _ErrorLogEntryDto():
return $default(_that.id,_that.timestamp,_that.type,_that.message,_that.method,_that.path,_that.traceback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<String> timestamp,  List<String> type,  List<String> message,  List<String> method,  List<String> path,  List<String> traceback)?  $default,) {final _that = this;
switch (_that) {
case _ErrorLogEntryDto() when $default != null:
return $default(_that.id,_that.timestamp,_that.type,_that.message,_that.method,_that.path,_that.traceback);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ErrorLogEntryDto extends ErrorLogEntryDto {
  const _ErrorLogEntryDto({this.id = '',  List<String> timestamp = const <String>[],  List<String> type = const <String>[],  List<String> message = const <String>[],  List<String> method = const <String>[],  List<String> path = const <String>[],  List<String> traceback = const <String>[]}): _timestamp = timestamp,_type = type,_message = message,_method = method,_path = path,_traceback = traceback,super._();
  factory _ErrorLogEntryDto.fromJson(Map<String, dynamic> json) => _$ErrorLogEntryDtoFromJson(json);

@override@JsonKey() final  String id;
 final  List<String> _timestamp;
@override@JsonKey() List<String> get timestamp {
  if (_timestamp is EqualUnmodifiableListView) return _timestamp;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timestamp);
}

 final  List<String> _type;
@override@JsonKey() List<String> get type {
  if (_type is EqualUnmodifiableListView) return _type;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_type);
}

 final  List<String> _message;
@override@JsonKey() List<String> get message {
  if (_message is EqualUnmodifiableListView) return _message;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_message);
}

 final  List<String> _method;
@override@JsonKey() List<String> get method {
  if (_method is EqualUnmodifiableListView) return _method;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_method);
}

 final  List<String> _path;
@override@JsonKey() List<String> get path {
  if (_path is EqualUnmodifiableListView) return _path;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_path);
}

 final  List<String> _traceback;
@override@JsonKey() List<String> get traceback {
  if (_traceback is EqualUnmodifiableListView) return _traceback;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_traceback);
}


/// Create a copy of ErrorLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorLogEntryDtoCopyWith<_ErrorLogEntryDto> get copyWith => __$ErrorLogEntryDtoCopyWithImpl<_ErrorLogEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ErrorLogEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorLogEntryDto&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.timestamp, _timestamp)&&const DeepCollectionEquality().equals(other.type, _type)&&const DeepCollectionEquality().equals(other.message, _message)&&const DeepCollectionEquality().equals(other.method, _method)&&const DeepCollectionEquality().equals(other.path, _path)&&const DeepCollectionEquality().equals(other.traceback, _traceback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_timestamp),const DeepCollectionEquality().hash(_type),const DeepCollectionEquality().hash(_message),const DeepCollectionEquality().hash(_method),const DeepCollectionEquality().hash(_path),const DeepCollectionEquality().hash(_traceback));
}

@override
String toString() {
    return 'ErrorLogEntryDto(id: $id, timestamp: $timestamp, type: $type, message: $message, method: $method, path: $path, traceback: $traceback)';
}


}

/// @nodoc
abstract mixin class _$ErrorLogEntryDtoCopyWith<$Res> implements $ErrorLogEntryDtoCopyWith<$Res> {
  factory _$ErrorLogEntryDtoCopyWith(_ErrorLogEntryDto value, $Res Function(_ErrorLogEntryDto) _then) = __$ErrorLogEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, List<String> timestamp, List<String> type, List<String> message, List<String> method, List<String> path, List<String> traceback
});




}
/// @nodoc
class __$ErrorLogEntryDtoCopyWithImpl<$Res>
    implements _$ErrorLogEntryDtoCopyWith<$Res> {
  __$ErrorLogEntryDtoCopyWithImpl(this._self, this._then);

  final _ErrorLogEntryDto _self;
  final $Res Function(_ErrorLogEntryDto) _then;

/// Create a copy of ErrorLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timestamp = null,Object? type = null,Object? message = null,Object? method = null,Object? path = null,Object? traceback = null,}) {
  return _then(_ErrorLogEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self._timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self._type : type // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self._message : message // ignore: cast_nullable_to_non_nullable
as List<String>,method: null == method ? _self._method : method // ignore: cast_nullable_to_non_nullable
as List<String>,path: null == path ? _self._path : path // ignore: cast_nullable_to_non_nullable
as List<String>,traceback: null == traceback ? _self._traceback : traceback // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
