// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_interest_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminInterestGroup {

 String get id; String get name;/// Short code ("WEB"); its lead roles are named after it.
 String get code;/// One of [igCategories].
 String get category; IgStatus get status;/// Everyone linked to it, members and mentors alike (the backend's
/// count). Null when the backend didn't send one.
 int? get members; String? get about;/// A link to learning resources (the dashboard's "Resource URL").
 String? get resource; String? get officeHours;/// Names (or muIDs) of its leads.
 List<String> get leads;/// Names of its active mentors.
 List<String> get mentors; String? get createdBy; DateTime? get createdAt; String? get updatedBy; DateTime? get updatedAt;
/// Create a copy of AdminInterestGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminInterestGroupCopyWith<AdminInterestGroup> get copyWith => _$AdminInterestGroupCopyWithImpl<AdminInterestGroup>(this as AdminInterestGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminInterestGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminInterestGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.members, _this.members) || other.members == _this.members)&&(identical(other.about, _this.about) || other.about == _this.about)&&(identical(other.resource, _this.resource) || other.resource == _this.resource)&&(identical(other.officeHours, _this.officeHours) || other.officeHours == _this.officeHours)&&const DeepCollectionEquality().equals(other.leads, _this.leads)&&const DeepCollectionEquality().equals(other.mentors, _this.mentors)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedBy, _this.updatedBy) || other.updatedBy == _this.updatedBy)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as AdminInterestGroup;
  return Object.hash(runtimeType,_this.id,_this.name,_this.code,_this.category,_this.status,_this.members,_this.about,_this.resource,_this.officeHours,const DeepCollectionEquality().hash(_this.leads),const DeepCollectionEquality().hash(_this.mentors),_this.createdBy,_this.createdAt,_this.updatedBy,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AdminInterestGroup;
  return 'AdminInterestGroup(id: ${_this.id}, name: ${_this.name}, code: ${_this.code}, category: ${_this.category}, status: ${_this.status}, members: ${_this.members}, about: ${_this.about}, resource: ${_this.resource}, officeHours: ${_this.officeHours}, leads: ${_this.leads}, mentors: ${_this.mentors}, createdBy: ${_this.createdBy}, createdAt: ${_this.createdAt}, updatedBy: ${_this.updatedBy}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AdminInterestGroupCopyWith<$Res>  {
  factory $AdminInterestGroupCopyWith(AdminInterestGroup value, $Res Function(AdminInterestGroup) _then) = _$AdminInterestGroupCopyWithImpl;
@useResult
$Res call({
 String id, String name, String code, String category, IgStatus status, int? members, String? about, String? resource, String? officeHours, List<String> leads, List<String> mentors, String? createdBy, DateTime? createdAt, String? updatedBy, DateTime? updatedAt
});




}
/// @nodoc
class _$AdminInterestGroupCopyWithImpl<$Res>
    implements $AdminInterestGroupCopyWith<$Res> {
  _$AdminInterestGroupCopyWithImpl(this._self, this._then);

  final AdminInterestGroup _self;
  final $Res Function(AdminInterestGroup) _then;

/// Create a copy of AdminInterestGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? code = null,Object? category = null,Object? status = null,Object? members = freezed,Object? about = freezed,Object? resource = freezed,Object? officeHours = freezed,Object? leads = null,Object? mentors = null,Object? createdBy = freezed,Object? createdAt = freezed,Object? updatedBy = freezed,Object? updatedAt = freezed,}) {
  return _then(AdminInterestGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IgStatus,members: freezed == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String?,resource: freezed == resource ? _self.resource : resource // ignore: cast_nullable_to_non_nullable
as String?,officeHours: freezed == officeHours ? _self.officeHours : officeHours // ignore: cast_nullable_to_non_nullable
as String?,leads: null == leads ? _self.leads : leads // ignore: cast_nullable_to_non_nullable
as List<String>,mentors: null == mentors ? _self.mentors : mentors // ignore: cast_nullable_to_non_nullable
as List<String>,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminInterestGroup].
extension AdminInterestGroupPatterns on AdminInterestGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminInterestGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminInterestGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminInterestGroup value)  $default,){
final _that = this;
switch (_that) {
case _AdminInterestGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminInterestGroup value)?  $default,){
final _that = this;
switch (_that) {
case _AdminInterestGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String code,  String category,  IgStatus status,  int? members,  String? about,  String? resource,  String? officeHours,  List<String> leads,  List<String> mentors,  String? createdBy,  DateTime? createdAt,  String? updatedBy,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminInterestGroup() when $default != null:
return $default(_that.id,_that.name,_that.code,_that.category,_that.status,_that.members,_that.about,_that.resource,_that.officeHours,_that.leads,_that.mentors,_that.createdBy,_that.createdAt,_that.updatedBy,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String code,  String category,  IgStatus status,  int? members,  String? about,  String? resource,  String? officeHours,  List<String> leads,  List<String> mentors,  String? createdBy,  DateTime? createdAt,  String? updatedBy,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AdminInterestGroup():
return $default(_that.id,_that.name,_that.code,_that.category,_that.status,_that.members,_that.about,_that.resource,_that.officeHours,_that.leads,_that.mentors,_that.createdBy,_that.createdAt,_that.updatedBy,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String code,  String category,  IgStatus status,  int? members,  String? about,  String? resource,  String? officeHours,  List<String> leads,  List<String> mentors,  String? createdBy,  DateTime? createdAt,  String? updatedBy,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AdminInterestGroup() when $default != null:
return $default(_that.id,_that.name,_that.code,_that.category,_that.status,_that.members,_that.about,_that.resource,_that.officeHours,_that.leads,_that.mentors,_that.createdBy,_that.createdAt,_that.updatedBy,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _AdminInterestGroup implements AdminInterestGroup {
  const _AdminInterestGroup({required this.id, required this.name, required this.code, required this.category, required this.status, this.members, this.about, this.resource, this.officeHours,  List<String> leads = const <String>[],  List<String> mentors = const <String>[], this.createdBy, this.createdAt, this.updatedBy, this.updatedAt}): _leads = leads,_mentors = mentors;
  

@override final  String id;
@override final  String name;
/// Short code ("WEB"); its lead roles are named after it.
@override final  String code;
/// One of [igCategories].
@override final  String category;
@override final  IgStatus status;
/// Everyone linked to it, members and mentors alike (the backend's
/// count). Null when the backend didn't send one.
@override final  int? members;
@override final  String? about;
/// A link to learning resources (the dashboard's "Resource URL").
@override final  String? resource;
@override final  String? officeHours;
/// Names (or muIDs) of its leads.
 final  List<String> _leads;
/// Names (or muIDs) of its leads.
@override@JsonKey() List<String> get leads {
  if (_leads is EqualUnmodifiableListView) return _leads;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_leads);
}

/// Names of its active mentors.
 final  List<String> _mentors;
/// Names of its active mentors.
@override@JsonKey() List<String> get mentors {
  if (_mentors is EqualUnmodifiableListView) return _mentors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mentors);
}

@override final  String? createdBy;
@override final  DateTime? createdAt;
@override final  String? updatedBy;
@override final  DateTime? updatedAt;

/// Create a copy of AdminInterestGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminInterestGroupCopyWith<_AdminInterestGroup> get copyWith => __$AdminInterestGroupCopyWithImpl<_AdminInterestGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminInterestGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.members, members) || other.members == members)&&(identical(other.about, about) || other.about == about)&&(identical(other.resource, resource) || other.resource == resource)&&(identical(other.officeHours, officeHours) || other.officeHours == officeHours)&&const DeepCollectionEquality().equals(other.leads, _leads)&&const DeepCollectionEquality().equals(other.mentors, _mentors)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,code,category,status,members,about,resource,officeHours,const DeepCollectionEquality().hash(_leads),const DeepCollectionEquality().hash(_mentors),createdBy,createdAt,updatedBy,updatedAt);
}

@override
String toString() {
    return 'AdminInterestGroup(id: $id, name: $name, code: $code, category: $category, status: $status, members: $members, about: $about, resource: $resource, officeHours: $officeHours, leads: $leads, mentors: $mentors, createdBy: $createdBy, createdAt: $createdAt, updatedBy: $updatedBy, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AdminInterestGroupCopyWith<$Res> implements $AdminInterestGroupCopyWith<$Res> {
  factory _$AdminInterestGroupCopyWith(_AdminInterestGroup value, $Res Function(_AdminInterestGroup) _then) = __$AdminInterestGroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String code, String category, IgStatus status, int? members, String? about, String? resource, String? officeHours, List<String> leads, List<String> mentors, String? createdBy, DateTime? createdAt, String? updatedBy, DateTime? updatedAt
});




}
/// @nodoc
class __$AdminInterestGroupCopyWithImpl<$Res>
    implements _$AdminInterestGroupCopyWith<$Res> {
  __$AdminInterestGroupCopyWithImpl(this._self, this._then);

  final _AdminInterestGroup _self;
  final $Res Function(_AdminInterestGroup) _then;

/// Create a copy of AdminInterestGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? code = null,Object? category = null,Object? status = null,Object? members = freezed,Object? about = freezed,Object? resource = freezed,Object? officeHours = freezed,Object? leads = null,Object? mentors = null,Object? createdBy = freezed,Object? createdAt = freezed,Object? updatedBy = freezed,Object? updatedAt = freezed,}) {
  return _then(_AdminInterestGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IgStatus,members: freezed == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as int?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String?,resource: freezed == resource ? _self.resource : resource // ignore: cast_nullable_to_non_nullable
as String?,officeHours: freezed == officeHours ? _self.officeHours : officeHours // ignore: cast_nullable_to_non_nullable
as String?,leads: null == leads ? _self._leads : leads // ignore: cast_nullable_to_non_nullable
as List<String>,mentors: null == mentors ? _self._mentors : mentors // ignore: cast_nullable_to_non_nullable
as List<String>,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
