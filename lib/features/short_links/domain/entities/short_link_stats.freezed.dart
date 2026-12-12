// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'short_link_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortLinkStats {

 ShortLink get link; int get totalClicks;/// When each click happened (UTC), newest first.
 List<DateTime> get clicks; List<ShortLinkTally> get sources; List<ShortLinkTally> get countries; List<ShortLinkTally> get regions; List<ShortLinkTally> get cities; List<ShortLinkTally> get devices; List<ShortLinkTally> get platforms; List<ShortLinkTally> get browsers;
/// Create a copy of ShortLinkStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortLinkStatsCopyWith<ShortLinkStats> get copyWith => _$ShortLinkStatsCopyWithImpl<ShortLinkStats>(this as ShortLinkStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortLinkStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortLinkStats&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.totalClicks, _this.totalClicks) || other.totalClicks == _this.totalClicks)&&const DeepCollectionEquality().equals(other.clicks, _this.clicks)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.countries, _this.countries)&&const DeepCollectionEquality().equals(other.regions, _this.regions)&&const DeepCollectionEquality().equals(other.cities, _this.cities)&&const DeepCollectionEquality().equals(other.devices, _this.devices)&&const DeepCollectionEquality().equals(other.platforms, _this.platforms)&&const DeepCollectionEquality().equals(other.browsers, _this.browsers));
}


@override
int get hashCode {
  final _this = this as ShortLinkStats;
  return Object.hash(runtimeType,_this.link,_this.totalClicks,const DeepCollectionEquality().hash(_this.clicks),const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.countries),const DeepCollectionEquality().hash(_this.regions),const DeepCollectionEquality().hash(_this.cities),const DeepCollectionEquality().hash(_this.devices),const DeepCollectionEquality().hash(_this.platforms),const DeepCollectionEquality().hash(_this.browsers));
}

@override
String toString() {
  final _this = this as ShortLinkStats;
  return 'ShortLinkStats(link: ${_this.link}, totalClicks: ${_this.totalClicks}, clicks: ${_this.clicks}, sources: ${_this.sources}, countries: ${_this.countries}, regions: ${_this.regions}, cities: ${_this.cities}, devices: ${_this.devices}, platforms: ${_this.platforms}, browsers: ${_this.browsers})';
}


}

/// @nodoc
abstract mixin class $ShortLinkStatsCopyWith<$Res>  {
  factory $ShortLinkStatsCopyWith(ShortLinkStats value, $Res Function(ShortLinkStats) _then) = _$ShortLinkStatsCopyWithImpl;
@useResult
$Res call({
 ShortLink link, int totalClicks, List<DateTime> clicks, List<ShortLinkTally> sources, List<ShortLinkTally> countries, List<ShortLinkTally> regions, List<ShortLinkTally> cities, List<ShortLinkTally> devices, List<ShortLinkTally> platforms, List<ShortLinkTally> browsers
});


$ShortLinkCopyWith<$Res> get link;

}
/// @nodoc
class _$ShortLinkStatsCopyWithImpl<$Res>
    implements $ShortLinkStatsCopyWith<$Res> {
  _$ShortLinkStatsCopyWithImpl(this._self, this._then);

  final ShortLinkStats _self;
  final $Res Function(ShortLinkStats) _then;

/// Create a copy of ShortLinkStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? link = null,Object? totalClicks = null,Object? clicks = null,Object? sources = null,Object? countries = null,Object? regions = null,Object? cities = null,Object? devices = null,Object? platforms = null,Object? browsers = null,}) {
  return _then(ShortLinkStats(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as ShortLink,totalClicks: null == totalClicks ? _self.totalClicks : totalClicks // ignore: cast_nullable_to_non_nullable
as int,clicks: null == clicks ? _self.clicks : clicks // ignore: cast_nullable_to_non_nullable
as List<DateTime>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,regions: null == regions ? _self.regions : regions // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,cities: null == cities ? _self.cities : cities // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,platforms: null == platforms ? _self.platforms : platforms // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,browsers: null == browsers ? _self.browsers : browsers // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,
  ));
}
/// Create a copy of ShortLinkStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortLinkCopyWith<$Res> get link {
  
  return $ShortLinkCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShortLinkStats].
extension ShortLinkStatsPatterns on ShortLinkStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortLinkStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortLinkStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortLinkStats value)  $default,){
final _that = this;
switch (_that) {
case _ShortLinkStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortLinkStats value)?  $default,){
final _that = this;
switch (_that) {
case _ShortLinkStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ShortLink link,  int totalClicks,  List<DateTime> clicks,  List<ShortLinkTally> sources,  List<ShortLinkTally> countries,  List<ShortLinkTally> regions,  List<ShortLinkTally> cities,  List<ShortLinkTally> devices,  List<ShortLinkTally> platforms,  List<ShortLinkTally> browsers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortLinkStats() when $default != null:
return $default(_that.link,_that.totalClicks,_that.clicks,_that.sources,_that.countries,_that.regions,_that.cities,_that.devices,_that.platforms,_that.browsers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ShortLink link,  int totalClicks,  List<DateTime> clicks,  List<ShortLinkTally> sources,  List<ShortLinkTally> countries,  List<ShortLinkTally> regions,  List<ShortLinkTally> cities,  List<ShortLinkTally> devices,  List<ShortLinkTally> platforms,  List<ShortLinkTally> browsers)  $default,) {final _that = this;
switch (_that) {
case _ShortLinkStats():
return $default(_that.link,_that.totalClicks,_that.clicks,_that.sources,_that.countries,_that.regions,_that.cities,_that.devices,_that.platforms,_that.browsers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ShortLink link,  int totalClicks,  List<DateTime> clicks,  List<ShortLinkTally> sources,  List<ShortLinkTally> countries,  List<ShortLinkTally> regions,  List<ShortLinkTally> cities,  List<ShortLinkTally> devices,  List<ShortLinkTally> platforms,  List<ShortLinkTally> browsers)?  $default,) {final _that = this;
switch (_that) {
case _ShortLinkStats() when $default != null:
return $default(_that.link,_that.totalClicks,_that.clicks,_that.sources,_that.countries,_that.regions,_that.cities,_that.devices,_that.platforms,_that.browsers);case _:
  return null;

}
}

}

/// @nodoc


class _ShortLinkStats extends ShortLinkStats {
  const _ShortLinkStats({required this.link, required this.totalClicks, required  List<DateTime> clicks, required  List<ShortLinkTally> sources, required  List<ShortLinkTally> countries, required  List<ShortLinkTally> regions, required  List<ShortLinkTally> cities, required  List<ShortLinkTally> devices, required  List<ShortLinkTally> platforms, required  List<ShortLinkTally> browsers}): _clicks = clicks,_sources = sources,_countries = countries,_regions = regions,_cities = cities,_devices = devices,_platforms = platforms,_browsers = browsers,super._();
  

@override final  ShortLink link;
@override final  int totalClicks;
/// When each click happened (UTC), newest first.
 final  List<DateTime> _clicks;
/// When each click happened (UTC), newest first.
@override List<DateTime> get clicks {
  if (_clicks is EqualUnmodifiableListView) return _clicks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clicks);
}

 final  List<ShortLinkTally> _sources;
@override List<ShortLinkTally> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

 final  List<ShortLinkTally> _countries;
@override List<ShortLinkTally> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}

 final  List<ShortLinkTally> _regions;
@override List<ShortLinkTally> get regions {
  if (_regions is EqualUnmodifiableListView) return _regions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_regions);
}

 final  List<ShortLinkTally> _cities;
@override List<ShortLinkTally> get cities {
  if (_cities is EqualUnmodifiableListView) return _cities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cities);
}

 final  List<ShortLinkTally> _devices;
@override List<ShortLinkTally> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}

 final  List<ShortLinkTally> _platforms;
@override List<ShortLinkTally> get platforms {
  if (_platforms is EqualUnmodifiableListView) return _platforms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platforms);
}

 final  List<ShortLinkTally> _browsers;
@override List<ShortLinkTally> get browsers {
  if (_browsers is EqualUnmodifiableListView) return _browsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_browsers);
}


/// Create a copy of ShortLinkStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortLinkStatsCopyWith<_ShortLinkStats> get copyWith => __$ShortLinkStatsCopyWithImpl<_ShortLinkStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortLinkStats&&(identical(other.link, link) || other.link == link)&&(identical(other.totalClicks, totalClicks) || other.totalClicks == totalClicks)&&const DeepCollectionEquality().equals(other.clicks, _clicks)&&const DeepCollectionEquality().equals(other.sources, _sources)&&const DeepCollectionEquality().equals(other.countries, _countries)&&const DeepCollectionEquality().equals(other.regions, _regions)&&const DeepCollectionEquality().equals(other.cities, _cities)&&const DeepCollectionEquality().equals(other.devices, _devices)&&const DeepCollectionEquality().equals(other.platforms, _platforms)&&const DeepCollectionEquality().equals(other.browsers, _browsers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,link,totalClicks,const DeepCollectionEquality().hash(_clicks),const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_countries),const DeepCollectionEquality().hash(_regions),const DeepCollectionEquality().hash(_cities),const DeepCollectionEquality().hash(_devices),const DeepCollectionEquality().hash(_platforms),const DeepCollectionEquality().hash(_browsers));
}

@override
String toString() {
    return 'ShortLinkStats(link: $link, totalClicks: $totalClicks, clicks: $clicks, sources: $sources, countries: $countries, regions: $regions, cities: $cities, devices: $devices, platforms: $platforms, browsers: $browsers)';
}


}

/// @nodoc
abstract mixin class _$ShortLinkStatsCopyWith<$Res> implements $ShortLinkStatsCopyWith<$Res> {
  factory _$ShortLinkStatsCopyWith(_ShortLinkStats value, $Res Function(_ShortLinkStats) _then) = __$ShortLinkStatsCopyWithImpl;
@override @useResult
$Res call({
 ShortLink link, int totalClicks, List<DateTime> clicks, List<ShortLinkTally> sources, List<ShortLinkTally> countries, List<ShortLinkTally> regions, List<ShortLinkTally> cities, List<ShortLinkTally> devices, List<ShortLinkTally> platforms, List<ShortLinkTally> browsers
});


@override $ShortLinkCopyWith<$Res> get link;

}
/// @nodoc
class __$ShortLinkStatsCopyWithImpl<$Res>
    implements _$ShortLinkStatsCopyWith<$Res> {
  __$ShortLinkStatsCopyWithImpl(this._self, this._then);

  final _ShortLinkStats _self;
  final $Res Function(_ShortLinkStats) _then;

/// Create a copy of ShortLinkStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? link = null,Object? totalClicks = null,Object? clicks = null,Object? sources = null,Object? countries = null,Object? regions = null,Object? cities = null,Object? devices = null,Object? platforms = null,Object? browsers = null,}) {
  return _then(_ShortLinkStats(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as ShortLink,totalClicks: null == totalClicks ? _self.totalClicks : totalClicks // ignore: cast_nullable_to_non_nullable
as int,clicks: null == clicks ? _self._clicks : clicks // ignore: cast_nullable_to_non_nullable
as List<DateTime>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,regions: null == regions ? _self._regions : regions // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,cities: null == cities ? _self._cities : cities // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,platforms: null == platforms ? _self._platforms : platforms // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,browsers: null == browsers ? _self._browsers : browsers // ignore: cast_nullable_to_non_nullable
as List<ShortLinkTally>,
  ));
}

/// Create a copy of ShortLinkStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShortLinkCopyWith<$Res> get link {
  
  return $ShortLinkCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}

// dart format on
