// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'short_link_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShortLinkStatsDto {

 int get totalClicks; Map<String, int> get browsers; Map<String, int> get platforms; Map<String, int> get devices; Map<String, int> get sources; Map<String, int> get countries; Map<String, int> get region; Map<String, int> get city;/// `{all_time: [[ISO time, 1], …]}`: one pair per click.
 Map<String, dynamic> get timeBasedData; String get longUrl; String get shortUrl; String get title; String? get createdBy; String? get updatedBy;
/// Create a copy of ShortLinkStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortLinkStatsDtoCopyWith<ShortLinkStatsDto> get copyWith => _$ShortLinkStatsDtoCopyWithImpl<ShortLinkStatsDto>(this as ShortLinkStatsDto, _$identity);

  /// Serializes this ShortLinkStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShortLinkStatsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortLinkStatsDto&&(identical(other.totalClicks, _this.totalClicks) || other.totalClicks == _this.totalClicks)&&const DeepCollectionEquality().equals(other.browsers, _this.browsers)&&const DeepCollectionEquality().equals(other.platforms, _this.platforms)&&const DeepCollectionEquality().equals(other.devices, _this.devices)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.countries, _this.countries)&&const DeepCollectionEquality().equals(other.region, _this.region)&&const DeepCollectionEquality().equals(other.city, _this.city)&&const DeepCollectionEquality().equals(other.timeBasedData, _this.timeBasedData)&&(identical(other.longUrl, _this.longUrl) || other.longUrl == _this.longUrl)&&(identical(other.shortUrl, _this.shortUrl) || other.shortUrl == _this.shortUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.updatedBy, _this.updatedBy) || other.updatedBy == _this.updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShortLinkStatsDto;
  return Object.hash(runtimeType,_this.totalClicks,const DeepCollectionEquality().hash(_this.browsers),const DeepCollectionEquality().hash(_this.platforms),const DeepCollectionEquality().hash(_this.devices),const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.countries),const DeepCollectionEquality().hash(_this.region),const DeepCollectionEquality().hash(_this.city),const DeepCollectionEquality().hash(_this.timeBasedData),_this.longUrl,_this.shortUrl,_this.title,_this.createdBy,_this.updatedBy);
}

@override
String toString() {
  final _this = this as ShortLinkStatsDto;
  return 'ShortLinkStatsDto(totalClicks: ${_this.totalClicks}, browsers: ${_this.browsers}, platforms: ${_this.platforms}, devices: ${_this.devices}, sources: ${_this.sources}, countries: ${_this.countries}, region: ${_this.region}, city: ${_this.city}, timeBasedData: ${_this.timeBasedData}, longUrl: ${_this.longUrl}, shortUrl: ${_this.shortUrl}, title: ${_this.title}, createdBy: ${_this.createdBy}, updatedBy: ${_this.updatedBy})';
}


}

/// @nodoc
abstract mixin class $ShortLinkStatsDtoCopyWith<$Res>  {
  factory $ShortLinkStatsDtoCopyWith(ShortLinkStatsDto value, $Res Function(ShortLinkStatsDto) _then) = _$ShortLinkStatsDtoCopyWithImpl;
@useResult
$Res call({
 int totalClicks, Map<String, int> browsers, Map<String, int> platforms, Map<String, int> devices, Map<String, int> sources, Map<String, int> countries, Map<String, int> region, Map<String, int> city, Map<String, dynamic> timeBasedData, String longUrl, String shortUrl, String title, String? createdBy, String? updatedBy
});




}
/// @nodoc
class _$ShortLinkStatsDtoCopyWithImpl<$Res>
    implements $ShortLinkStatsDtoCopyWith<$Res> {
  _$ShortLinkStatsDtoCopyWithImpl(this._self, this._then);

  final ShortLinkStatsDto _self;
  final $Res Function(ShortLinkStatsDto) _then;

/// Create a copy of ShortLinkStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalClicks = null,Object? browsers = null,Object? platforms = null,Object? devices = null,Object? sources = null,Object? countries = null,Object? region = null,Object? city = null,Object? timeBasedData = null,Object? longUrl = null,Object? shortUrl = null,Object? title = null,Object? createdBy = freezed,Object? updatedBy = freezed,}) {
  return _then(ShortLinkStatsDto(
totalClicks: null == totalClicks ? _self.totalClicks : totalClicks // ignore: cast_nullable_to_non_nullable
as int,browsers: null == browsers ? _self.browsers : browsers // ignore: cast_nullable_to_non_nullable
as Map<String, int>,platforms: null == platforms ? _self.platforms : platforms // ignore: cast_nullable_to_non_nullable
as Map<String, int>,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, int>,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as Map<String, int>,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as Map<String, int>,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as Map<String, int>,timeBasedData: null == timeBasedData ? _self.timeBasedData : timeBasedData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortLinkStatsDto].
extension ShortLinkStatsDtoPatterns on ShortLinkStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortLinkStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortLinkStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortLinkStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _ShortLinkStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortLinkStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShortLinkStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalClicks,  Map<String, int> browsers,  Map<String, int> platforms,  Map<String, int> devices,  Map<String, int> sources,  Map<String, int> countries,  Map<String, int> region,  Map<String, int> city,  Map<String, dynamic> timeBasedData,  String longUrl,  String shortUrl,  String title,  String? createdBy,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortLinkStatsDto() when $default != null:
return $default(_that.totalClicks,_that.browsers,_that.platforms,_that.devices,_that.sources,_that.countries,_that.region,_that.city,_that.timeBasedData,_that.longUrl,_that.shortUrl,_that.title,_that.createdBy,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalClicks,  Map<String, int> browsers,  Map<String, int> platforms,  Map<String, int> devices,  Map<String, int> sources,  Map<String, int> countries,  Map<String, int> region,  Map<String, int> city,  Map<String, dynamic> timeBasedData,  String longUrl,  String shortUrl,  String title,  String? createdBy,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _ShortLinkStatsDto():
return $default(_that.totalClicks,_that.browsers,_that.platforms,_that.devices,_that.sources,_that.countries,_that.region,_that.city,_that.timeBasedData,_that.longUrl,_that.shortUrl,_that.title,_that.createdBy,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalClicks,  Map<String, int> browsers,  Map<String, int> platforms,  Map<String, int> devices,  Map<String, int> sources,  Map<String, int> countries,  Map<String, int> region,  Map<String, int> city,  Map<String, dynamic> timeBasedData,  String longUrl,  String shortUrl,  String title,  String? createdBy,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _ShortLinkStatsDto() when $default != null:
return $default(_that.totalClicks,_that.browsers,_that.platforms,_that.devices,_that.sources,_that.countries,_that.region,_that.city,_that.timeBasedData,_that.longUrl,_that.shortUrl,_that.title,_that.createdBy,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShortLinkStatsDto extends ShortLinkStatsDto {
  const _ShortLinkStatsDto({this.totalClicks = 0,  Map<String, int> browsers = const <String, int>{},  Map<String, int> platforms = const <String, int>{},  Map<String, int> devices = const <String, int>{},  Map<String, int> sources = const <String, int>{},  Map<String, int> countries = const <String, int>{},  Map<String, int> region = const <String, int>{},  Map<String, int> city = const <String, int>{},  Map<String, dynamic> timeBasedData = const <String, dynamic>{}, this.longUrl = '', this.shortUrl = '', this.title = '', this.createdBy, this.updatedBy}): _browsers = browsers,_platforms = platforms,_devices = devices,_sources = sources,_countries = countries,_region = region,_city = city,_timeBasedData = timeBasedData,super._();
  factory _ShortLinkStatsDto.fromJson(Map<String, dynamic> json) => _$ShortLinkStatsDtoFromJson(json);

@override@JsonKey() final  int totalClicks;
 final  Map<String, int> _browsers;
@override@JsonKey() Map<String, int> get browsers {
  if (_browsers is EqualUnmodifiableMapView) return _browsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_browsers);
}

 final  Map<String, int> _platforms;
@override@JsonKey() Map<String, int> get platforms {
  if (_platforms is EqualUnmodifiableMapView) return _platforms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_platforms);
}

 final  Map<String, int> _devices;
@override@JsonKey() Map<String, int> get devices {
  if (_devices is EqualUnmodifiableMapView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_devices);
}

 final  Map<String, int> _sources;
@override@JsonKey() Map<String, int> get sources {
  if (_sources is EqualUnmodifiableMapView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sources);
}

 final  Map<String, int> _countries;
@override@JsonKey() Map<String, int> get countries {
  if (_countries is EqualUnmodifiableMapView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countries);
}

 final  Map<String, int> _region;
@override@JsonKey() Map<String, int> get region {
  if (_region is EqualUnmodifiableMapView) return _region;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_region);
}

 final  Map<String, int> _city;
@override@JsonKey() Map<String, int> get city {
  if (_city is EqualUnmodifiableMapView) return _city;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_city);
}

/// `{all_time: [[ISO time, 1], …]}`: one pair per click.
 final  Map<String, dynamic> _timeBasedData;
/// `{all_time: [[ISO time, 1], …]}`: one pair per click.
@override@JsonKey() Map<String, dynamic> get timeBasedData {
  if (_timeBasedData is EqualUnmodifiableMapView) return _timeBasedData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_timeBasedData);
}

@override@JsonKey() final  String longUrl;
@override@JsonKey() final  String shortUrl;
@override@JsonKey() final  String title;
@override final  String? createdBy;
@override final  String? updatedBy;

/// Create a copy of ShortLinkStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortLinkStatsDtoCopyWith<_ShortLinkStatsDto> get copyWith => __$ShortLinkStatsDtoCopyWithImpl<_ShortLinkStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShortLinkStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortLinkStatsDto&&(identical(other.totalClicks, totalClicks) || other.totalClicks == totalClicks)&&const DeepCollectionEquality().equals(other.browsers, _browsers)&&const DeepCollectionEquality().equals(other.platforms, _platforms)&&const DeepCollectionEquality().equals(other.devices, _devices)&&const DeepCollectionEquality().equals(other.sources, _sources)&&const DeepCollectionEquality().equals(other.countries, _countries)&&const DeepCollectionEquality().equals(other.region, _region)&&const DeepCollectionEquality().equals(other.city, _city)&&const DeepCollectionEquality().equals(other.timeBasedData, _timeBasedData)&&(identical(other.longUrl, longUrl) || other.longUrl == longUrl)&&(identical(other.shortUrl, shortUrl) || other.shortUrl == shortUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalClicks,const DeepCollectionEquality().hash(_browsers),const DeepCollectionEquality().hash(_platforms),const DeepCollectionEquality().hash(_devices),const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_countries),const DeepCollectionEquality().hash(_region),const DeepCollectionEquality().hash(_city),const DeepCollectionEquality().hash(_timeBasedData),longUrl,shortUrl,title,createdBy,updatedBy);
}

@override
String toString() {
    return 'ShortLinkStatsDto(totalClicks: $totalClicks, browsers: $browsers, platforms: $platforms, devices: $devices, sources: $sources, countries: $countries, region: $region, city: $city, timeBasedData: $timeBasedData, longUrl: $longUrl, shortUrl: $shortUrl, title: $title, createdBy: $createdBy, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$ShortLinkStatsDtoCopyWith<$Res> implements $ShortLinkStatsDtoCopyWith<$Res> {
  factory _$ShortLinkStatsDtoCopyWith(_ShortLinkStatsDto value, $Res Function(_ShortLinkStatsDto) _then) = __$ShortLinkStatsDtoCopyWithImpl;
@override @useResult
$Res call({
 int totalClicks, Map<String, int> browsers, Map<String, int> platforms, Map<String, int> devices, Map<String, int> sources, Map<String, int> countries, Map<String, int> region, Map<String, int> city, Map<String, dynamic> timeBasedData, String longUrl, String shortUrl, String title, String? createdBy, String? updatedBy
});




}
/// @nodoc
class __$ShortLinkStatsDtoCopyWithImpl<$Res>
    implements _$ShortLinkStatsDtoCopyWith<$Res> {
  __$ShortLinkStatsDtoCopyWithImpl(this._self, this._then);

  final _ShortLinkStatsDto _self;
  final $Res Function(_ShortLinkStatsDto) _then;

/// Create a copy of ShortLinkStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalClicks = null,Object? browsers = null,Object? platforms = null,Object? devices = null,Object? sources = null,Object? countries = null,Object? region = null,Object? city = null,Object? timeBasedData = null,Object? longUrl = null,Object? shortUrl = null,Object? title = null,Object? createdBy = freezed,Object? updatedBy = freezed,}) {
  return _then(_ShortLinkStatsDto(
totalClicks: null == totalClicks ? _self.totalClicks : totalClicks // ignore: cast_nullable_to_non_nullable
as int,browsers: null == browsers ? _self._browsers : browsers // ignore: cast_nullable_to_non_nullable
as Map<String, int>,platforms: null == platforms ? _self._platforms : platforms // ignore: cast_nullable_to_non_nullable
as Map<String, int>,devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, int>,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as Map<String, int>,region: null == region ? _self._region : region // ignore: cast_nullable_to_non_nullable
as Map<String, int>,city: null == city ? _self._city : city // ignore: cast_nullable_to_non_nullable
as Map<String, int>,timeBasedData: null == timeBasedData ? _self._timeBasedData : timeBasedData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
