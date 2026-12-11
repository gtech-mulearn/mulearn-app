// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_achievement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminAchievement {

 String get id; String get name; String get description;/// "Badge", "Certificate"…
 String get type; List<String> get tags;/// Whether the member can claim a verifiable credential for it.
 bool get hasVc;
/// Create a copy of AdminAchievement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAchievementCopyWith<AdminAchievement> get copyWith => _$AdminAchievementCopyWithImpl<AdminAchievement>(this as AdminAchievement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminAchievement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAchievement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.hasVc, _this.hasVc) || other.hasVc == _this.hasVc));
}


@override
int get hashCode {
  final _this = this as AdminAchievement;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.type,const DeepCollectionEquality().hash(_this.tags),_this.hasVc);
}

@override
String toString() {
  final _this = this as AdminAchievement;
  return 'AdminAchievement(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, type: ${_this.type}, tags: ${_this.tags}, hasVc: ${_this.hasVc})';
}


}

/// @nodoc
abstract mixin class $AdminAchievementCopyWith<$Res>  {
  factory $AdminAchievementCopyWith(AdminAchievement value, $Res Function(AdminAchievement) _then) = _$AdminAchievementCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String type, List<String> tags, bool hasVc
});




}
/// @nodoc
class _$AdminAchievementCopyWithImpl<$Res>
    implements $AdminAchievementCopyWith<$Res> {
  _$AdminAchievementCopyWithImpl(this._self, this._then);

  final AdminAchievement _self;
  final $Res Function(AdminAchievement) _then;

/// Create a copy of AdminAchievement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? type = null,Object? tags = null,Object? hasVc = null,}) {
  return _then(AdminAchievement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,hasVc: null == hasVc ? _self.hasVc : hasVc // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminAchievement].
extension AdminAchievementPatterns on AdminAchievement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminAchievement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminAchievement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminAchievement value)  $default,){
final _that = this;
switch (_that) {
case _AdminAchievement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminAchievement value)?  $default,){
final _that = this;
switch (_that) {
case _AdminAchievement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String type,  List<String> tags,  bool hasVc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminAchievement() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.type,_that.tags,_that.hasVc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String type,  List<String> tags,  bool hasVc)  $default,) {final _that = this;
switch (_that) {
case _AdminAchievement():
return $default(_that.id,_that.name,_that.description,_that.type,_that.tags,_that.hasVc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String type,  List<String> tags,  bool hasVc)?  $default,) {final _that = this;
switch (_that) {
case _AdminAchievement() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.type,_that.tags,_that.hasVc);case _:
  return null;

}
}

}

/// @nodoc


class _AdminAchievement implements AdminAchievement {
  const _AdminAchievement({required this.id, required this.name, this.description = '', this.type = '',  List<String> tags = const <String>[], this.hasVc = false}): _tags = tags;
  

@override final  String id;
@override final  String name;
@override@JsonKey() final  String description;
/// "Badge", "Certificate"…
@override@JsonKey() final  String type;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

/// Whether the member can claim a verifiable credential for it.
@override@JsonKey() final  bool hasVc;

/// Create a copy of AdminAchievement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminAchievementCopyWith<_AdminAchievement> get copyWith => __$AdminAchievementCopyWithImpl<_AdminAchievement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminAchievement&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.hasVc, hasVc) || other.hasVc == hasVc));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,type,const DeepCollectionEquality().hash(_tags),hasVc);
}

@override
String toString() {
    return 'AdminAchievement(id: $id, name: $name, description: $description, type: $type, tags: $tags, hasVc: $hasVc)';
}


}

/// @nodoc
abstract mixin class _$AdminAchievementCopyWith<$Res> implements $AdminAchievementCopyWith<$Res> {
  factory _$AdminAchievementCopyWith(_AdminAchievement value, $Res Function(_AdminAchievement) _then) = __$AdminAchievementCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String type, List<String> tags, bool hasVc
});




}
/// @nodoc
class __$AdminAchievementCopyWithImpl<$Res>
    implements _$AdminAchievementCopyWith<$Res> {
  __$AdminAchievementCopyWithImpl(this._self, this._then);

  final _AdminAchievement _self;
  final $Res Function(_AdminAchievement) _then;

/// Create a copy of AdminAchievement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? type = null,Object? tags = null,Object? hasVc = null,}) {
  return _then(_AdminAchievement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,hasVc: null == hasVc ? _self.hasVc : hasVc // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
