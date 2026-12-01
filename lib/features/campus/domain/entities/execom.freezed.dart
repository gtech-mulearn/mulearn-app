// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'execom.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExecomMember {

 String get id; String get userId; String get fullName; String get muid; String get roleTitle; String? get igName;
/// Create a copy of ExecomMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExecomMemberCopyWith<ExecomMember> get copyWith => _$ExecomMemberCopyWithImpl<ExecomMember>(this as ExecomMember, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExecomMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExecomMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.roleTitle, _this.roleTitle) || other.roleTitle == _this.roleTitle)&&(identical(other.igName, _this.igName) || other.igName == _this.igName));
}


@override
int get hashCode {
  final _this = this as ExecomMember;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.fullName,_this.muid,_this.roleTitle,_this.igName);
}

@override
String toString() {
  final _this = this as ExecomMember;
  return 'ExecomMember(id: ${_this.id}, userId: ${_this.userId}, fullName: ${_this.fullName}, muid: ${_this.muid}, roleTitle: ${_this.roleTitle}, igName: ${_this.igName})';
}


}

/// @nodoc
abstract mixin class $ExecomMemberCopyWith<$Res>  {
  factory $ExecomMemberCopyWith(ExecomMember value, $Res Function(ExecomMember) _then) = _$ExecomMemberCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String fullName, String muid, String roleTitle, String? igName
});




}
/// @nodoc
class _$ExecomMemberCopyWithImpl<$Res>
    implements $ExecomMemberCopyWith<$Res> {
  _$ExecomMemberCopyWithImpl(this._self, this._then);

  final ExecomMember _self;
  final $Res Function(ExecomMember) _then;

/// Create a copy of ExecomMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? fullName = null,Object? muid = null,Object? roleTitle = null,Object? igName = freezed,}) {
  return _then(ExecomMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,roleTitle: null == roleTitle ? _self.roleTitle : roleTitle // ignore: cast_nullable_to_non_nullable
as String,igName: freezed == igName ? _self.igName : igName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExecomMember].
extension ExecomMemberPatterns on ExecomMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExecomMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExecomMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExecomMember value)  $default,){
final _that = this;
switch (_that) {
case _ExecomMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExecomMember value)?  $default,){
final _that = this;
switch (_that) {
case _ExecomMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String fullName,  String muid,  String roleTitle,  String? igName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExecomMember() when $default != null:
return $default(_that.id,_that.userId,_that.fullName,_that.muid,_that.roleTitle,_that.igName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String fullName,  String muid,  String roleTitle,  String? igName)  $default,) {final _that = this;
switch (_that) {
case _ExecomMember():
return $default(_that.id,_that.userId,_that.fullName,_that.muid,_that.roleTitle,_that.igName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String fullName,  String muid,  String roleTitle,  String? igName)?  $default,) {final _that = this;
switch (_that) {
case _ExecomMember() when $default != null:
return $default(_that.id,_that.userId,_that.fullName,_that.muid,_that.roleTitle,_that.igName);case _:
  return null;

}
}

}

/// @nodoc


class _ExecomMember implements ExecomMember {
  const _ExecomMember({required this.id, required this.userId, required this.fullName, required this.muid, required this.roleTitle, this.igName});
  

@override final  String id;
@override final  String userId;
@override final  String fullName;
@override final  String muid;
@override final  String roleTitle;
@override final  String? igName;

/// Create a copy of ExecomMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExecomMemberCopyWith<_ExecomMember> get copyWith => __$ExecomMemberCopyWithImpl<_ExecomMember>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExecomMember&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.roleTitle, roleTitle) || other.roleTitle == roleTitle)&&(identical(other.igName, igName) || other.igName == igName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,fullName,muid,roleTitle,igName);
}

@override
String toString() {
    return 'ExecomMember(id: $id, userId: $userId, fullName: $fullName, muid: $muid, roleTitle: $roleTitle, igName: $igName)';
}


}

/// @nodoc
abstract mixin class _$ExecomMemberCopyWith<$Res> implements $ExecomMemberCopyWith<$Res> {
  factory _$ExecomMemberCopyWith(_ExecomMember value, $Res Function(_ExecomMember) _then) = __$ExecomMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String fullName, String muid, String roleTitle, String? igName
});




}
/// @nodoc
class __$ExecomMemberCopyWithImpl<$Res>
    implements _$ExecomMemberCopyWith<$Res> {
  __$ExecomMemberCopyWithImpl(this._self, this._then);

  final _ExecomMember _self;
  final $Res Function(_ExecomMember) _then;

/// Create a copy of ExecomMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? fullName = null,Object? muid = null,Object? roleTitle = null,Object? igName = freezed,}) {
  return _then(_ExecomMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,roleTitle: null == roleTitle ? _self.roleTitle : roleTitle // ignore: cast_nullable_to_non_nullable
as String,igName: freezed == igName ? _self.igName : igName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ExecomCandidate {

 String get id; String get fullName; String get muid;
/// Create a copy of ExecomCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExecomCandidateCopyWith<ExecomCandidate> get copyWith => _$ExecomCandidateCopyWithImpl<ExecomCandidate>(this as ExecomCandidate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExecomCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExecomCandidate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.muid, _this.muid) || other.muid == _this.muid));
}


@override
int get hashCode {
  final _this = this as ExecomCandidate;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.muid);
}

@override
String toString() {
  final _this = this as ExecomCandidate;
  return 'ExecomCandidate(id: ${_this.id}, fullName: ${_this.fullName}, muid: ${_this.muid})';
}


}

/// @nodoc
abstract mixin class $ExecomCandidateCopyWith<$Res>  {
  factory $ExecomCandidateCopyWith(ExecomCandidate value, $Res Function(ExecomCandidate) _then) = _$ExecomCandidateCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String muid
});




}
/// @nodoc
class _$ExecomCandidateCopyWithImpl<$Res>
    implements $ExecomCandidateCopyWith<$Res> {
  _$ExecomCandidateCopyWithImpl(this._self, this._then);

  final ExecomCandidate _self;
  final $Res Function(ExecomCandidate) _then;

/// Create a copy of ExecomCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? muid = null,}) {
  return _then(ExecomCandidate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExecomCandidate].
extension ExecomCandidatePatterns on ExecomCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExecomCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExecomCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExecomCandidate value)  $default,){
final _that = this;
switch (_that) {
case _ExecomCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExecomCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _ExecomCandidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fullName,  String muid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExecomCandidate() when $default != null:
return $default(_that.id,_that.fullName,_that.muid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fullName,  String muid)  $default,) {final _that = this;
switch (_that) {
case _ExecomCandidate():
return $default(_that.id,_that.fullName,_that.muid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fullName,  String muid)?  $default,) {final _that = this;
switch (_that) {
case _ExecomCandidate() when $default != null:
return $default(_that.id,_that.fullName,_that.muid);case _:
  return null;

}
}

}

/// @nodoc


class _ExecomCandidate implements ExecomCandidate {
  const _ExecomCandidate({required this.id, required this.fullName, required this.muid});
  

@override final  String id;
@override final  String fullName;
@override final  String muid;

/// Create a copy of ExecomCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExecomCandidateCopyWith<_ExecomCandidate> get copyWith => __$ExecomCandidateCopyWithImpl<_ExecomCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExecomCandidate&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.muid, muid) || other.muid == muid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,muid);
}

@override
String toString() {
    return 'ExecomCandidate(id: $id, fullName: $fullName, muid: $muid)';
}


}

/// @nodoc
abstract mixin class _$ExecomCandidateCopyWith<$Res> implements $ExecomCandidateCopyWith<$Res> {
  factory _$ExecomCandidateCopyWith(_ExecomCandidate value, $Res Function(_ExecomCandidate) _then) = __$ExecomCandidateCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String muid
});




}
/// @nodoc
class __$ExecomCandidateCopyWithImpl<$Res>
    implements _$ExecomCandidateCopyWith<$Res> {
  __$ExecomCandidateCopyWithImpl(this._self, this._then);

  final _ExecomCandidate _self;
  final $Res Function(_ExecomCandidate) _then;

/// Create a copy of ExecomCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? muid = null,}) {
  return _then(_ExecomCandidate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
