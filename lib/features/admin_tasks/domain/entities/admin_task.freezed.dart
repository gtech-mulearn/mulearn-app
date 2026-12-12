// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminTaskRow {

 String get id; String get title; String get hashtag; bool get active; int? get karma; bool get variableKarma; String? get interestGroup; String? get type; String? get level;
/// Create a copy of AdminTaskRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminTaskRowCopyWith<AdminTaskRow> get copyWith => _$AdminTaskRowCopyWithImpl<AdminTaskRow>(this as AdminTaskRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminTaskRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminTaskRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.variableKarma, _this.variableKarma) || other.variableKarma == _this.variableKarma)&&(identical(other.interestGroup, _this.interestGroup) || other.interestGroup == _this.interestGroup)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as AdminTaskRow;
  return Object.hash(runtimeType,_this.id,_this.title,_this.hashtag,_this.active,_this.karma,_this.variableKarma,_this.interestGroup,_this.type,_this.level);
}

@override
String toString() {
  final _this = this as AdminTaskRow;
  return 'AdminTaskRow(id: ${_this.id}, title: ${_this.title}, hashtag: ${_this.hashtag}, active: ${_this.active}, karma: ${_this.karma}, variableKarma: ${_this.variableKarma}, interestGroup: ${_this.interestGroup}, type: ${_this.type}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AdminTaskRowCopyWith<$Res>  {
  factory $AdminTaskRowCopyWith(AdminTaskRow value, $Res Function(AdminTaskRow) _then) = _$AdminTaskRowCopyWithImpl;
@useResult
$Res call({
 String id, String title, String hashtag, bool active, int? karma, bool variableKarma, String? interestGroup, String? type, String? level
});




}
/// @nodoc
class _$AdminTaskRowCopyWithImpl<$Res>
    implements $AdminTaskRowCopyWith<$Res> {
  _$AdminTaskRowCopyWithImpl(this._self, this._then);

  final AdminTaskRow _self;
  final $Res Function(AdminTaskRow) _then;

/// Create a copy of AdminTaskRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? hashtag = null,Object? active = null,Object? karma = freezed,Object? variableKarma = null,Object? interestGroup = freezed,Object? type = freezed,Object? level = freezed,}) {
  return _then(AdminTaskRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,variableKarma: null == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool,interestGroup: freezed == interestGroup ? _self.interestGroup : interestGroup // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminTaskRow].
extension AdminTaskRowPatterns on AdminTaskRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminTaskRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminTaskRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminTaskRow value)  $default,){
final _that = this;
switch (_that) {
case _AdminTaskRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminTaskRow value)?  $default,){
final _that = this;
switch (_that) {
case _AdminTaskRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String hashtag,  bool active,  int? karma,  bool variableKarma,  String? interestGroup,  String? type,  String? level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminTaskRow() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.karma,_that.variableKarma,_that.interestGroup,_that.type,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String hashtag,  bool active,  int? karma,  bool variableKarma,  String? interestGroup,  String? type,  String? level)  $default,) {final _that = this;
switch (_that) {
case _AdminTaskRow():
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.karma,_that.variableKarma,_that.interestGroup,_that.type,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String hashtag,  bool active,  int? karma,  bool variableKarma,  String? interestGroup,  String? type,  String? level)?  $default,) {final _that = this;
switch (_that) {
case _AdminTaskRow() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.karma,_that.variableKarma,_that.interestGroup,_that.type,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _AdminTaskRow implements AdminTaskRow {
  const _AdminTaskRow({required this.id, required this.title, required this.hashtag, required this.active, this.karma, this.variableKarma = false, this.interestGroup, this.type, this.level});
  

@override final  String id;
@override final  String title;
@override final  String hashtag;
@override final  bool active;
@override final  int? karma;
@override@JsonKey() final  bool variableKarma;
@override final  String? interestGroup;
@override final  String? type;
@override final  String? level;

/// Create a copy of AdminTaskRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminTaskRowCopyWith<_AdminTaskRow> get copyWith => __$AdminTaskRowCopyWithImpl<_AdminTaskRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminTaskRow&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.active, active) || other.active == active)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.variableKarma, variableKarma) || other.variableKarma == variableKarma)&&(identical(other.interestGroup, interestGroup) || other.interestGroup == interestGroup)&&(identical(other.type, type) || other.type == type)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,hashtag,active,karma,variableKarma,interestGroup,type,level);
}

@override
String toString() {
    return 'AdminTaskRow(id: $id, title: $title, hashtag: $hashtag, active: $active, karma: $karma, variableKarma: $variableKarma, interestGroup: $interestGroup, type: $type, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AdminTaskRowCopyWith<$Res> implements $AdminTaskRowCopyWith<$Res> {
  factory _$AdminTaskRowCopyWith(_AdminTaskRow value, $Res Function(_AdminTaskRow) _then) = __$AdminTaskRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String hashtag, bool active, int? karma, bool variableKarma, String? interestGroup, String? type, String? level
});




}
/// @nodoc
class __$AdminTaskRowCopyWithImpl<$Res>
    implements _$AdminTaskRowCopyWith<$Res> {
  __$AdminTaskRowCopyWithImpl(this._self, this._then);

  final _AdminTaskRow _self;
  final $Res Function(_AdminTaskRow) _then;

/// Create a copy of AdminTaskRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? hashtag = null,Object? active = null,Object? karma = freezed,Object? variableKarma = null,Object? interestGroup = freezed,Object? type = freezed,Object? level = freezed,}) {
  return _then(_AdminTaskRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,variableKarma: null == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool,interestGroup: freezed == interestGroup ? _self.interestGroup : interestGroup // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AdminTask {

 String get id; String get title; String get hashtag; bool get active; String? get description; int? get karma;/// The dashboard's "Variable karma" flag.
 bool get variableKarma;/// The dashboard's "Usage count" (1 unless set).
 int get usageCount; String? get interestGroupId; String? get typeId; String? get levelId;
/// Create a copy of AdminTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminTaskCopyWith<AdminTask> get copyWith => _$AdminTaskCopyWithImpl<AdminTask>(this as AdminTask, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminTask;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminTask&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.variableKarma, _this.variableKarma) || other.variableKarma == _this.variableKarma)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&(identical(other.interestGroupId, _this.interestGroupId) || other.interestGroupId == _this.interestGroupId)&&(identical(other.typeId, _this.typeId) || other.typeId == _this.typeId)&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId));
}


@override
int get hashCode {
  final _this = this as AdminTask;
  return Object.hash(runtimeType,_this.id,_this.title,_this.hashtag,_this.active,_this.description,_this.karma,_this.variableKarma,_this.usageCount,_this.interestGroupId,_this.typeId,_this.levelId);
}

@override
String toString() {
  final _this = this as AdminTask;
  return 'AdminTask(id: ${_this.id}, title: ${_this.title}, hashtag: ${_this.hashtag}, active: ${_this.active}, description: ${_this.description}, karma: ${_this.karma}, variableKarma: ${_this.variableKarma}, usageCount: ${_this.usageCount}, interestGroupId: ${_this.interestGroupId}, typeId: ${_this.typeId}, levelId: ${_this.levelId})';
}


}

/// @nodoc
abstract mixin class $AdminTaskCopyWith<$Res>  {
  factory $AdminTaskCopyWith(AdminTask value, $Res Function(AdminTask) _then) = _$AdminTaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, String hashtag, bool active, String? description, int? karma, bool variableKarma, int usageCount, String? interestGroupId, String? typeId, String? levelId
});




}
/// @nodoc
class _$AdminTaskCopyWithImpl<$Res>
    implements $AdminTaskCopyWith<$Res> {
  _$AdminTaskCopyWithImpl(this._self, this._then);

  final AdminTask _self;
  final $Res Function(AdminTask) _then;

/// Create a copy of AdminTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? hashtag = null,Object? active = null,Object? description = freezed,Object? karma = freezed,Object? variableKarma = null,Object? usageCount = null,Object? interestGroupId = freezed,Object? typeId = freezed,Object? levelId = freezed,}) {
  return _then(AdminTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,variableKarma: null == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,interestGroupId: freezed == interestGroupId ? _self.interestGroupId : interestGroupId // ignore: cast_nullable_to_non_nullable
as String?,typeId: freezed == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as String?,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminTask].
extension AdminTaskPatterns on AdminTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminTask value)  $default,){
final _that = this;
switch (_that) {
case _AdminTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminTask value)?  $default,){
final _that = this;
switch (_that) {
case _AdminTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String hashtag,  bool active,  String? description,  int? karma,  bool variableKarma,  int usageCount,  String? interestGroupId,  String? typeId,  String? levelId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminTask() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.description,_that.karma,_that.variableKarma,_that.usageCount,_that.interestGroupId,_that.typeId,_that.levelId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String hashtag,  bool active,  String? description,  int? karma,  bool variableKarma,  int usageCount,  String? interestGroupId,  String? typeId,  String? levelId)  $default,) {final _that = this;
switch (_that) {
case _AdminTask():
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.description,_that.karma,_that.variableKarma,_that.usageCount,_that.interestGroupId,_that.typeId,_that.levelId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String hashtag,  bool active,  String? description,  int? karma,  bool variableKarma,  int usageCount,  String? interestGroupId,  String? typeId,  String? levelId)?  $default,) {final _that = this;
switch (_that) {
case _AdminTask() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.description,_that.karma,_that.variableKarma,_that.usageCount,_that.interestGroupId,_that.typeId,_that.levelId);case _:
  return null;

}
}

}

/// @nodoc


class _AdminTask implements AdminTask {
  const _AdminTask({required this.id, required this.title, required this.hashtag, required this.active, this.description, this.karma, this.variableKarma = false, this.usageCount = 1, this.interestGroupId, this.typeId, this.levelId});
  

@override final  String id;
@override final  String title;
@override final  String hashtag;
@override final  bool active;
@override final  String? description;
@override final  int? karma;
/// The dashboard's "Variable karma" flag.
@override@JsonKey() final  bool variableKarma;
/// The dashboard's "Usage count" (1 unless set).
@override@JsonKey() final  int usageCount;
@override final  String? interestGroupId;
@override final  String? typeId;
@override final  String? levelId;

/// Create a copy of AdminTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminTaskCopyWith<_AdminTask> get copyWith => __$AdminTaskCopyWithImpl<_AdminTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.active, active) || other.active == active)&&(identical(other.description, description) || other.description == description)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.variableKarma, variableKarma) || other.variableKarma == variableKarma)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&(identical(other.interestGroupId, interestGroupId) || other.interestGroupId == interestGroupId)&&(identical(other.typeId, typeId) || other.typeId == typeId)&&(identical(other.levelId, levelId) || other.levelId == levelId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,hashtag,active,description,karma,variableKarma,usageCount,interestGroupId,typeId,levelId);
}

@override
String toString() {
    return 'AdminTask(id: $id, title: $title, hashtag: $hashtag, active: $active, description: $description, karma: $karma, variableKarma: $variableKarma, usageCount: $usageCount, interestGroupId: $interestGroupId, typeId: $typeId, levelId: $levelId)';
}


}

/// @nodoc
abstract mixin class _$AdminTaskCopyWith<$Res> implements $AdminTaskCopyWith<$Res> {
  factory _$AdminTaskCopyWith(_AdminTask value, $Res Function(_AdminTask) _then) = __$AdminTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String hashtag, bool active, String? description, int? karma, bool variableKarma, int usageCount, String? interestGroupId, String? typeId, String? levelId
});




}
/// @nodoc
class __$AdminTaskCopyWithImpl<$Res>
    implements _$AdminTaskCopyWith<$Res> {
  __$AdminTaskCopyWithImpl(this._self, this._then);

  final _AdminTask _self;
  final $Res Function(_AdminTask) _then;

/// Create a copy of AdminTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? hashtag = null,Object? active = null,Object? description = freezed,Object? karma = freezed,Object? variableKarma = null,Object? usageCount = null,Object? interestGroupId = freezed,Object? typeId = freezed,Object? levelId = freezed,}) {
  return _then(_AdminTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,variableKarma: null == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,interestGroupId: freezed == interestGroupId ? _self.interestGroupId : interestGroupId // ignore: cast_nullable_to_non_nullable
as String?,typeId: freezed == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as String?,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
