// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PushStats {

 int get days; int get devices; int get users; List<PushStatsRow> get rows;/// How each copy version of a reminder did, sent pushes only.
 List<PushVersionStat> get versions;
/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsCopyWith<PushStats> get copyWith => _$PushStatsCopyWithImpl<PushStats>(this as PushStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStats&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.devices, _this.devices) || other.devices == _this.devices)&&(identical(other.users, _this.users) || other.users == _this.users)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&const DeepCollectionEquality().equals(other.versions, _this.versions));
}


@override
int get hashCode {
  final _this = this as PushStats;
  return Object.hash(runtimeType,_this.days,_this.devices,_this.users,const DeepCollectionEquality().hash(_this.rows),const DeepCollectionEquality().hash(_this.versions));
}

@override
String toString() {
  final _this = this as PushStats;
  return 'PushStats(days: ${_this.days}, devices: ${_this.devices}, users: ${_this.users}, rows: ${_this.rows}, versions: ${_this.versions})';
}


}

/// @nodoc
abstract mixin class $PushStatsCopyWith<$Res>  {
  factory $PushStatsCopyWith(PushStats value, $Res Function(PushStats) _then) = _$PushStatsCopyWithImpl;
@useResult
$Res call({
 int days, int devices, int users, List<PushStatsRow> rows, List<PushVersionStat> versions
});




}
/// @nodoc
class _$PushStatsCopyWithImpl<$Res>
    implements $PushStatsCopyWith<$Res> {
  _$PushStatsCopyWithImpl(this._self, this._then);

  final PushStats _self;
  final $Res Function(PushStats) _then;

/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? devices = null,Object? users = null,Object? rows = null,Object? versions = null,}) {
  return _then(PushStats(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<PushStatsRow>,versions: null == versions ? _self.versions : versions // ignore: cast_nullable_to_non_nullable
as List<PushVersionStat>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStats].
extension PushStatsPatterns on PushStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStats value)  $default,){
final _that = this;
switch (_that) {
case _PushStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStats value)?  $default,){
final _that = this;
switch (_that) {
case _PushStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int days,  int devices,  int users,  List<PushStatsRow> rows,  List<PushVersionStat> versions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStats() when $default != null:
return $default(_that.days,_that.devices,_that.users,_that.rows,_that.versions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int days,  int devices,  int users,  List<PushStatsRow> rows,  List<PushVersionStat> versions)  $default,) {final _that = this;
switch (_that) {
case _PushStats():
return $default(_that.days,_that.devices,_that.users,_that.rows,_that.versions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int days,  int devices,  int users,  List<PushStatsRow> rows,  List<PushVersionStat> versions)?  $default,) {final _that = this;
switch (_that) {
case _PushStats() when $default != null:
return $default(_that.days,_that.devices,_that.users,_that.rows,_that.versions);case _:
  return null;

}
}

}

/// @nodoc


class _PushStats extends PushStats {
  const _PushStats({required this.days, required this.devices, required this.users, required  List<PushStatsRow> rows,  List<PushVersionStat> versions = const <PushVersionStat>[]}): _rows = rows,_versions = versions,super._();
  

@override final  int days;
@override final  int devices;
@override final  int users;
 final  List<PushStatsRow> _rows;
@override List<PushStatsRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

/// How each copy version of a reminder did, sent pushes only.
 final  List<PushVersionStat> _versions;
/// How each copy version of a reminder did, sent pushes only.
@override@JsonKey() List<PushVersionStat> get versions {
  if (_versions is EqualUnmodifiableListView) return _versions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_versions);
}


/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsCopyWith<_PushStats> get copyWith => __$PushStatsCopyWithImpl<_PushStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStats&&(identical(other.days, days) || other.days == days)&&(identical(other.devices, devices) || other.devices == devices)&&(identical(other.users, users) || other.users == users)&&const DeepCollectionEquality().equals(other.rows, _rows)&&const DeepCollectionEquality().equals(other.versions, _versions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,days,devices,users,const DeepCollectionEquality().hash(_rows),const DeepCollectionEquality().hash(_versions));
}

@override
String toString() {
    return 'PushStats(days: $days, devices: $devices, users: $users, rows: $rows, versions: $versions)';
}


}

/// @nodoc
abstract mixin class _$PushStatsCopyWith<$Res> implements $PushStatsCopyWith<$Res> {
  factory _$PushStatsCopyWith(_PushStats value, $Res Function(_PushStats) _then) = __$PushStatsCopyWithImpl;
@override @useResult
$Res call({
 int days, int devices, int users, List<PushStatsRow> rows, List<PushVersionStat> versions
});




}
/// @nodoc
class __$PushStatsCopyWithImpl<$Res>
    implements _$PushStatsCopyWith<$Res> {
  __$PushStatsCopyWithImpl(this._self, this._then);

  final _PushStats _self;
  final $Res Function(_PushStats) _then;

/// Create a copy of PushStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? devices = null,Object? users = null,Object? rows = null,Object? versions = null,}) {
  return _then(_PushStats(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<PushStatsRow>,versions: null == versions ? _self._versions : versions // ignore: cast_nullable_to_non_nullable
as List<PushVersionStat>,
  ));
}


}

/// @nodoc
mixin _$PushVersionStat {

 String get group; String get key; int get sent; int get opened;
/// Create a copy of PushVersionStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushVersionStatCopyWith<PushVersionStat> get copyWith => _$PushVersionStatCopyWithImpl<PushVersionStat>(this as PushVersionStat, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushVersionStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushVersionStat&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.opened, _this.opened) || other.opened == _this.opened));
}


@override
int get hashCode {
  final _this = this as PushVersionStat;
  return Object.hash(runtimeType,_this.group,_this.key,_this.sent,_this.opened);
}

@override
String toString() {
  final _this = this as PushVersionStat;
  return 'PushVersionStat(group: ${_this.group}, key: ${_this.key}, sent: ${_this.sent}, opened: ${_this.opened})';
}


}

/// @nodoc
abstract mixin class $PushVersionStatCopyWith<$Res>  {
  factory $PushVersionStatCopyWith(PushVersionStat value, $Res Function(PushVersionStat) _then) = _$PushVersionStatCopyWithImpl;
@useResult
$Res call({
 String group, String key, int sent, int opened
});




}
/// @nodoc
class _$PushVersionStatCopyWithImpl<$Res>
    implements $PushVersionStatCopyWith<$Res> {
  _$PushVersionStatCopyWithImpl(this._self, this._then);

  final PushVersionStat _self;
  final $Res Function(PushVersionStat) _then;

/// Create a copy of PushVersionStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = null,Object? key = null,Object? sent = null,Object? opened = null,}) {
  return _then(PushVersionStat(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushVersionStat].
extension PushVersionStatPatterns on PushVersionStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushVersionStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushVersionStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushVersionStat value)  $default,){
final _that = this;
switch (_that) {
case _PushVersionStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushVersionStat value)?  $default,){
final _that = this;
switch (_that) {
case _PushVersionStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String group,  String key,  int sent,  int opened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushVersionStat() when $default != null:
return $default(_that.group,_that.key,_that.sent,_that.opened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String group,  String key,  int sent,  int opened)  $default,) {final _that = this;
switch (_that) {
case _PushVersionStat():
return $default(_that.group,_that.key,_that.sent,_that.opened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String group,  String key,  int sent,  int opened)?  $default,) {final _that = this;
switch (_that) {
case _PushVersionStat() when $default != null:
return $default(_that.group,_that.key,_that.sent,_that.opened);case _:
  return null;

}
}

}

/// @nodoc


class _PushVersionStat extends PushVersionStat {
  const _PushVersionStat({required this.group, required this.key, required this.sent, required this.opened}): super._();
  

@override final  String group;
@override final  String key;
@override final  int sent;
@override final  int opened;

/// Create a copy of PushVersionStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushVersionStatCopyWith<_PushVersionStat> get copyWith => __$PushVersionStatCopyWithImpl<_PushVersionStat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushVersionStat&&(identical(other.group, group) || other.group == group)&&(identical(other.key, key) || other.key == key)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.opened, opened) || other.opened == opened));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group,key,sent,opened);
}

@override
String toString() {
    return 'PushVersionStat(group: $group, key: $key, sent: $sent, opened: $opened)';
}


}

/// @nodoc
abstract mixin class _$PushVersionStatCopyWith<$Res> implements $PushVersionStatCopyWith<$Res> {
  factory _$PushVersionStatCopyWith(_PushVersionStat value, $Res Function(_PushVersionStat) _then) = __$PushVersionStatCopyWithImpl;
@override @useResult
$Res call({
 String group, String key, int sent, int opened
});




}
/// @nodoc
class __$PushVersionStatCopyWithImpl<$Res>
    implements _$PushVersionStatCopyWith<$Res> {
  __$PushVersionStatCopyWithImpl(this._self, this._then);

  final _PushVersionStat _self;
  final $Res Function(_PushVersionStat) _then;

/// Create a copy of PushVersionStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = null,Object? key = null,Object? sent = null,Object? opened = null,}) {
  return _then(_PushVersionStat(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PushStatsRow {

 String get source; String get kind; String get status; int get count; int get opened;
/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsRowCopyWith<PushStatsRow> get copyWith => _$PushStatsRowCopyWithImpl<PushStatsRow>(this as PushStatsRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushStatsRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStatsRow&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.opened, _this.opened) || other.opened == _this.opened));
}


@override
int get hashCode {
  final _this = this as PushStatsRow;
  return Object.hash(runtimeType,_this.source,_this.kind,_this.status,_this.count,_this.opened);
}

@override
String toString() {
  final _this = this as PushStatsRow;
  return 'PushStatsRow(source: ${_this.source}, kind: ${_this.kind}, status: ${_this.status}, count: ${_this.count}, opened: ${_this.opened})';
}


}

/// @nodoc
abstract mixin class $PushStatsRowCopyWith<$Res>  {
  factory $PushStatsRowCopyWith(PushStatsRow value, $Res Function(PushStatsRow) _then) = _$PushStatsRowCopyWithImpl;
@useResult
$Res call({
 String source, String kind, String status, int count, int opened
});




}
/// @nodoc
class _$PushStatsRowCopyWithImpl<$Res>
    implements $PushStatsRowCopyWith<$Res> {
  _$PushStatsRowCopyWithImpl(this._self, this._then);

  final PushStatsRow _self;
  final $Res Function(PushStatsRow) _then;

/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? count = null,Object? opened = null,}) {
  return _then(PushStatsRow(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStatsRow].
extension PushStatsRowPatterns on PushStatsRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStatsRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStatsRow value)  $default,){
final _that = this;
switch (_that) {
case _PushStatsRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStatsRow value)?  $default,){
final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int count,  int opened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.count,_that.opened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String kind,  String status,  int count,  int opened)  $default,) {final _that = this;
switch (_that) {
case _PushStatsRow():
return $default(_that.source,_that.kind,_that.status,_that.count,_that.opened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String kind,  String status,  int count,  int opened)?  $default,) {final _that = this;
switch (_that) {
case _PushStatsRow() when $default != null:
return $default(_that.source,_that.kind,_that.status,_that.count,_that.opened);case _:
  return null;

}
}

}

/// @nodoc


class _PushStatsRow implements PushStatsRow {
  const _PushStatsRow({required this.source, required this.kind, required this.status, required this.count, required this.opened});
  

@override final  String source;
@override final  String kind;
@override final  String status;
@override final  int count;
@override final  int opened;

/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsRowCopyWith<_PushStatsRow> get copyWith => __$PushStatsRowCopyWithImpl<_PushStatsRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStatsRow&&(identical(other.source, source) || other.source == source)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.count, count) || other.count == count)&&(identical(other.opened, opened) || other.opened == opened));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,kind,status,count,opened);
}

@override
String toString() {
    return 'PushStatsRow(source: $source, kind: $kind, status: $status, count: $count, opened: $opened)';
}


}

/// @nodoc
abstract mixin class _$PushStatsRowCopyWith<$Res> implements $PushStatsRowCopyWith<$Res> {
  factory _$PushStatsRowCopyWith(_PushStatsRow value, $Res Function(_PushStatsRow) _then) = __$PushStatsRowCopyWithImpl;
@override @useResult
$Res call({
 String source, String kind, String status, int count, int opened
});




}
/// @nodoc
class __$PushStatsRowCopyWithImpl<$Res>
    implements _$PushStatsRowCopyWith<$Res> {
  __$PushStatsRowCopyWithImpl(this._self, this._then);

  final _PushStatsRow _self;
  final $Res Function(_PushStatsRow) _then;

/// Create a copy of PushStatsRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? kind = null,Object? status = null,Object? count = null,Object? opened = null,}) {
  return _then(_PushStatsRow(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PushStatsLine {

 String get source; String get kind; int get sent; int get opened; int get failed; Map<String, int> get skipped;
/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushStatsLineCopyWith<PushStatsLine> get copyWith => _$PushStatsLineCopyWithImpl<PushStatsLine>(this as PushStatsLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PushStatsLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushStatsLine&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.opened, _this.opened) || other.opened == _this.opened)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&const DeepCollectionEquality().equals(other.skipped, _this.skipped));
}


@override
int get hashCode {
  final _this = this as PushStatsLine;
  return Object.hash(runtimeType,_this.source,_this.kind,_this.sent,_this.opened,_this.failed,const DeepCollectionEquality().hash(_this.skipped));
}

@override
String toString() {
  final _this = this as PushStatsLine;
  return 'PushStatsLine(source: ${_this.source}, kind: ${_this.kind}, sent: ${_this.sent}, opened: ${_this.opened}, failed: ${_this.failed}, skipped: ${_this.skipped})';
}


}

/// @nodoc
abstract mixin class $PushStatsLineCopyWith<$Res>  {
  factory $PushStatsLineCopyWith(PushStatsLine value, $Res Function(PushStatsLine) _then) = _$PushStatsLineCopyWithImpl;
@useResult
$Res call({
 String source, String kind, int sent, int opened, int failed, Map<String, int> skipped
});




}
/// @nodoc
class _$PushStatsLineCopyWithImpl<$Res>
    implements $PushStatsLineCopyWith<$Res> {
  _$PushStatsLineCopyWithImpl(this._self, this._then);

  final PushStatsLine _self;
  final $Res Function(PushStatsLine) _then;

/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? kind = null,Object? sent = null,Object? opened = null,Object? failed = null,Object? skipped = null,}) {
  return _then(PushStatsLine(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [PushStatsLine].
extension PushStatsLinePatterns on PushStatsLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushStatsLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushStatsLine value)  $default,){
final _that = this;
switch (_that) {
case _PushStatsLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushStatsLine value)?  $default,){
final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String kind,  int sent,  int opened,  int failed,  Map<String, int> skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
return $default(_that.source,_that.kind,_that.sent,_that.opened,_that.failed,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String kind,  int sent,  int opened,  int failed,  Map<String, int> skipped)  $default,) {final _that = this;
switch (_that) {
case _PushStatsLine():
return $default(_that.source,_that.kind,_that.sent,_that.opened,_that.failed,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String kind,  int sent,  int opened,  int failed,  Map<String, int> skipped)?  $default,) {final _that = this;
switch (_that) {
case _PushStatsLine() when $default != null:
return $default(_that.source,_that.kind,_that.sent,_that.opened,_that.failed,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc


class _PushStatsLine implements PushStatsLine {
  const _PushStatsLine({required this.source, required this.kind, required this.sent, required this.opened, required this.failed, required  Map<String, int> skipped}): _skipped = skipped;
  

@override final  String source;
@override final  String kind;
@override final  int sent;
@override final  int opened;
@override final  int failed;
 final  Map<String, int> _skipped;
@override Map<String, int> get skipped {
  if (_skipped is EqualUnmodifiableMapView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skipped);
}


/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushStatsLineCopyWith<_PushStatsLine> get copyWith => __$PushStatsLineCopyWithImpl<_PushStatsLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushStatsLine&&(identical(other.source, source) || other.source == source)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.opened, opened) || other.opened == opened)&&(identical(other.failed, failed) || other.failed == failed)&&const DeepCollectionEquality().equals(other.skipped, _skipped));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,kind,sent,opened,failed,const DeepCollectionEquality().hash(_skipped));
}

@override
String toString() {
    return 'PushStatsLine(source: $source, kind: $kind, sent: $sent, opened: $opened, failed: $failed, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$PushStatsLineCopyWith<$Res> implements $PushStatsLineCopyWith<$Res> {
  factory _$PushStatsLineCopyWith(_PushStatsLine value, $Res Function(_PushStatsLine) _then) = __$PushStatsLineCopyWithImpl;
@override @useResult
$Res call({
 String source, String kind, int sent, int opened, int failed, Map<String, int> skipped
});




}
/// @nodoc
class __$PushStatsLineCopyWithImpl<$Res>
    implements _$PushStatsLineCopyWith<$Res> {
  __$PushStatsLineCopyWithImpl(this._self, this._then);

  final _PushStatsLine _self;
  final $Res Function(_PushStatsLine) _then;

/// Create a copy of PushStatsLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? kind = null,Object? sent = null,Object? opened = null,Object? failed = null,Object? skipped = null,}) {
  return _then(_PushStatsLine(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,opened: null == opened ? _self.opened : opened // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
