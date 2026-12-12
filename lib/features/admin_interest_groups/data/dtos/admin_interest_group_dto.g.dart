// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_interest_group_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminInterestGroupDto _$AdminInterestGroupDtoFromJson(
  Map<String, dynamic> json,
) => _AdminInterestGroupDto(
  id: json['id'] as String,
  name: json['name'] as String,
  code: json['code'] as String?,
  category: json['category'] as String?,
  status: json['status'] as String?,
  members: _count(json['members']),
  about: json['about'] as String?,
  resource: json['resource'] as String?,
  officeHours: json['office_hours'] as String?,
  leads: json['leads'] == null ? const <String>[] : _people(json['leads']),
  mentors: json['mentors'] == null
      ? const <String>[]
      : _people(json['mentors']),
  createdBy: json['created_by'] as String?,
  createdAt: json['created_at'] as String?,
  updatedBy: json['updated_by'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$AdminInterestGroupDtoToJson(
  _AdminInterestGroupDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'code': instance.code,
  'category': instance.category,
  'status': instance.status,
  'members': instance.members,
  'about': instance.about,
  'resource': instance.resource,
  'office_hours': instance.officeHours,
  'leads': instance.leads,
  'mentors': instance.mentors,
  'created_by': instance.createdBy,
  'created_at': instance.createdAt,
  'updated_by': instance.updatedBy,
  'updated_at': instance.updatedAt,
};
