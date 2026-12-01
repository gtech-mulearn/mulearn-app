// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campus_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CampusEvent {

 String get id; String get title; String get status; int get interestCount; List<String> get tags; DateTime? get start; DateTime? get end; String? get venueType; String? get venueCity;
/// Create a copy of CampusEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampusEventCopyWith<CampusEvent> get copyWith => _$CampusEventCopyWithImpl<CampusEvent>(this as CampusEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CampusEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampusEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.interestCount, _this.interestCount) || other.interestCount == _this.interestCount)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.venueType, _this.venueType) || other.venueType == _this.venueType)&&(identical(other.venueCity, _this.venueCity) || other.venueCity == _this.venueCity));
}


@override
int get hashCode {
  final _this = this as CampusEvent;
  return Object.hash(runtimeType,_this.id,_this.title,_this.status,_this.interestCount,const DeepCollectionEquality().hash(_this.tags),_this.start,_this.end,_this.venueType,_this.venueCity);
}

@override
String toString() {
  final _this = this as CampusEvent;
  return 'CampusEvent(id: ${_this.id}, title: ${_this.title}, status: ${_this.status}, interestCount: ${_this.interestCount}, tags: ${_this.tags}, start: ${_this.start}, end: ${_this.end}, venueType: ${_this.venueType}, venueCity: ${_this.venueCity})';
}


}

/// @nodoc
abstract mixin class $CampusEventCopyWith<$Res>  {
  factory $CampusEventCopyWith(CampusEvent value, $Res Function(CampusEvent) _then) = _$CampusEventCopyWithImpl;
@useResult
$Res call({
 String id, String title, String status, int interestCount, List<String> tags, DateTime? start, DateTime? end, String? venueType, String? venueCity
});




}
/// @nodoc
class _$CampusEventCopyWithImpl<$Res>
    implements $CampusEventCopyWith<$Res> {
  _$CampusEventCopyWithImpl(this._self, this._then);

  final CampusEvent _self;
  final $Res Function(CampusEvent) _then;

/// Create a copy of CampusEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? status = null,Object? interestCount = null,Object? tags = null,Object? start = freezed,Object? end = freezed,Object? venueType = freezed,Object? venueCity = freezed,}) {
  return _then(CampusEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,interestCount: null == interestCount ? _self.interestCount : interestCount // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,venueType: freezed == venueType ? _self.venueType : venueType // ignore: cast_nullable_to_non_nullable
as String?,venueCity: freezed == venueCity ? _self.venueCity : venueCity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CampusEvent].
extension CampusEventPatterns on CampusEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampusEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampusEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampusEvent value)  $default,){
final _that = this;
switch (_that) {
case _CampusEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampusEvent value)?  $default,){
final _that = this;
switch (_that) {
case _CampusEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String status,  int interestCount,  List<String> tags,  DateTime? start,  DateTime? end,  String? venueType,  String? venueCity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampusEvent() when $default != null:
return $default(_that.id,_that.title,_that.status,_that.interestCount,_that.tags,_that.start,_that.end,_that.venueType,_that.venueCity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String status,  int interestCount,  List<String> tags,  DateTime? start,  DateTime? end,  String? venueType,  String? venueCity)  $default,) {final _that = this;
switch (_that) {
case _CampusEvent():
return $default(_that.id,_that.title,_that.status,_that.interestCount,_that.tags,_that.start,_that.end,_that.venueType,_that.venueCity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String status,  int interestCount,  List<String> tags,  DateTime? start,  DateTime? end,  String? venueType,  String? venueCity)?  $default,) {final _that = this;
switch (_that) {
case _CampusEvent() when $default != null:
return $default(_that.id,_that.title,_that.status,_that.interestCount,_that.tags,_that.start,_that.end,_that.venueType,_that.venueCity);case _:
  return null;

}
}

}

/// @nodoc


class _CampusEvent implements CampusEvent {
  const _CampusEvent({required this.id, required this.title, required this.status, required this.interestCount, required  List<String> tags, this.start, this.end, this.venueType, this.venueCity}): _tags = tags;
  

@override final  String id;
@override final  String title;
@override final  String status;
@override final  int interestCount;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  DateTime? start;
@override final  DateTime? end;
@override final  String? venueType;
@override final  String? venueCity;

/// Create a copy of CampusEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampusEventCopyWith<_CampusEvent> get copyWith => __$CampusEventCopyWithImpl<_CampusEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampusEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.interestCount, interestCount) || other.interestCount == interestCount)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.venueType, venueType) || other.venueType == venueType)&&(identical(other.venueCity, venueCity) || other.venueCity == venueCity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,status,interestCount,const DeepCollectionEquality().hash(_tags),start,end,venueType,venueCity);
}

@override
String toString() {
    return 'CampusEvent(id: $id, title: $title, status: $status, interestCount: $interestCount, tags: $tags, start: $start, end: $end, venueType: $venueType, venueCity: $venueCity)';
}


}

/// @nodoc
abstract mixin class _$CampusEventCopyWith<$Res> implements $CampusEventCopyWith<$Res> {
  factory _$CampusEventCopyWith(_CampusEvent value, $Res Function(_CampusEvent) _then) = __$CampusEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String status, int interestCount, List<String> tags, DateTime? start, DateTime? end, String? venueType, String? venueCity
});




}
/// @nodoc
class __$CampusEventCopyWithImpl<$Res>
    implements _$CampusEventCopyWith<$Res> {
  __$CampusEventCopyWithImpl(this._self, this._then);

  final _CampusEvent _self;
  final $Res Function(_CampusEvent) _then;

/// Create a copy of CampusEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? status = null,Object? interestCount = null,Object? tags = null,Object? start = freezed,Object? end = freezed,Object? venueType = freezed,Object? venueCity = freezed,}) {
  return _then(_CampusEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,interestCount: null == interestCount ? _self.interestCount : interestCount // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,venueType: freezed == venueType ? _self.venueType : venueType // ignore: cast_nullable_to_non_nullable
as String?,venueCity: freezed == venueCity ? _self.venueCity : venueCity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
