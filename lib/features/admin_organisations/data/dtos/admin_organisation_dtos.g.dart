// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_organisation_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminOrgRowDto _$AdminOrgRowDtoFromJson(Map<String, dynamic> json) =>
    _AdminOrgRowDto(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      code: json['code'] as String? ?? '',
      affiliation: json['affiliation'] as String?,
      district: json['district'] as String?,
      state: json['state'] as String?,
      userCount: (json['user_count'] as num?)?.toInt(),
      totalKarma: (json['total_karma'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdminOrgRowDtoToJson(_AdminOrgRowDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'code': instance.code,
      'affiliation': instance.affiliation,
      'district': instance.district,
      'state': instance.state,
      'user_count': instance.userCount,
      'total_karma': instance.totalKarma,
    };

_AdminOrganisationDto _$AdminOrganisationDtoFromJson(
  Map<String, dynamic> json,
) => _AdminOrganisationDto(
  id: json['id'] as String,
  title: json['title'] as String? ?? '',
  code: json['code'] as String? ?? '',
  affiliationUuid: json['affiliation_uuid'] as String?,
  affiliationName: json['affiliation_name'] as String?,
  districtUuid: json['district_uuid'] as String?,
  districtName: json['district_name'] as String?,
  zoneName: json['zone_name'] as String?,
  stateName: json['state_name'] as String?,
  countryName: json['country_name'] as String?,
  karma: (json['karma'] as num?)?.toInt(),
  userCount: (json['user_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$AdminOrganisationDtoToJson(
  _AdminOrganisationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'code': instance.code,
  'affiliation_uuid': instance.affiliationUuid,
  'affiliation_name': instance.affiliationName,
  'district_uuid': instance.districtUuid,
  'district_name': instance.districtName,
  'zone_name': instance.zoneName,
  'state_name': instance.stateName,
  'country_name': instance.countryName,
  'karma': instance.karma,
  'user_count': instance.userCount,
};

_AffiliationDto _$AffiliationDtoFromJson(Map<String, dynamic> json) =>
    _AffiliationDto(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
    );

Map<String, dynamic> _$AffiliationDtoToJson(_AffiliationDto instance) =>
    <String, dynamic>{'id': instance.id, 'title': instance.title};

_LocationDto _$LocationDtoFromJson(Map<String, dynamic> json) => _LocationDto(
  id: json['id'] as String,
  location: json['location'] as String? ?? '',
);

Map<String, dynamic> _$LocationDtoToJson(_LocationDto instance) =>
    <String, dynamic>{'id': instance.id, 'location': instance.location};
