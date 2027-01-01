// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_team_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternTeamDto {

 String get id;@JsonKey(fromJson: textOrNull) String? get name;@JsonKey(fromJson: textOrNull) String? get code;
/// Create a copy of InternTeamDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTeamDtoCopyWith<InternTeamDto> get copyWith => _$InternTeamDtoCopyWithImpl<InternTeamDto>(this as InternTeamDto, _$identity);

  /// Serializes this InternTeamDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternTeamDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTeamDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternTeamDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.code);
}

@override
String toString() {
  final _this = this as InternTeamDto;
  return 'InternTeamDto(id: ${_this.id}, name: ${_this.name}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $InternTeamDtoCopyWith<$Res>  {
  factory $InternTeamDtoCopyWith(InternTeamDto value, $Res Function(InternTeamDto) _then) = _$InternTeamDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: textOrNull) String? name,@JsonKey(fromJson: textOrNull) String? code
});




}
/// @nodoc
class _$InternTeamDtoCopyWithImpl<$Res>
    implements $InternTeamDtoCopyWith<$Res> {
  _$InternTeamDtoCopyWithImpl(this._self, this._then);

  final InternTeamDto _self;
  final $Res Function(InternTeamDto) _then;

/// Create a copy of InternTeamDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? code = freezed,}) {
  return _then(InternTeamDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InternTeamDto].
extension InternTeamDtoPatterns on InternTeamDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternTeamDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternTeamDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternTeamDto value)  $default,){
final _that = this;
switch (_that) {
case _InternTeamDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternTeamDto value)?  $default,){
final _that = this;
switch (_that) {
case _InternTeamDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: textOrNull)  String? name, @JsonKey(fromJson: textOrNull)  String? code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternTeamDto() when $default != null:
return $default(_that.id,_that.name,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: textOrNull)  String? name, @JsonKey(fromJson: textOrNull)  String? code)  $default,) {final _that = this;
switch (_that) {
case _InternTeamDto():
return $default(_that.id,_that.name,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: textOrNull)  String? name, @JsonKey(fromJson: textOrNull)  String? code)?  $default,) {final _that = this;
switch (_that) {
case _InternTeamDto() when $default != null:
return $default(_that.id,_that.name,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternTeamDto extends InternTeamDto {
  const _InternTeamDto({required this.id, @JsonKey(fromJson: textOrNull) this.name, @JsonKey(fromJson: textOrNull) this.code}): super._();
  factory _InternTeamDto.fromJson(Map<String, dynamic> json) => _$InternTeamDtoFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: textOrNull) final  String? name;
@override@JsonKey(fromJson: textOrNull) final  String? code;

/// Create a copy of InternTeamDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternTeamDtoCopyWith<_InternTeamDto> get copyWith => __$InternTeamDtoCopyWithImpl<_InternTeamDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternTeamDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternTeamDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,code);
}

@override
String toString() {
    return 'InternTeamDto(id: $id, name: $name, code: $code)';
}


}

/// @nodoc
abstract mixin class _$InternTeamDtoCopyWith<$Res> implements $InternTeamDtoCopyWith<$Res> {
  factory _$InternTeamDtoCopyWith(_InternTeamDto value, $Res Function(_InternTeamDto) _then) = __$InternTeamDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: textOrNull) String? name,@JsonKey(fromJson: textOrNull) String? code
});




}
/// @nodoc
class __$InternTeamDtoCopyWithImpl<$Res>
    implements _$InternTeamDtoCopyWith<$Res> {
  __$InternTeamDtoCopyWithImpl(this._self, this._then);

  final _InternTeamDto _self;
  final $Res Function(_InternTeamDto) _then;

/// Create a copy of InternTeamDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? code = freezed,}) {
  return _then(_InternTeamDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
