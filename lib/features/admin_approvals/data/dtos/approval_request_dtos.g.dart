// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_request_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RoleRequestDto _$RoleRequestDtoFromJson(Map<String, dynamic> json) =>
    _RoleRequestDto(
      id: _id(json['id']),
      roleTitle: json['role_title'] as String? ?? '',
      fullName: json['full_name'] as String?,
      muid: json['muid'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      createdAt: json['created_at'] as String?,
      district: json['district'] as Map<String, dynamic>?,
      organizations:
          (json['organizations'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const <Map<String, dynamic>>[],
    );

Map<String, dynamic> _$RoleRequestDtoToJson(_RoleRequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role_title': instance.roleTitle,
      'full_name': instance.fullName,
      'muid': instance.muid,
      'email': instance.email,
      'mobile': instance.mobile,
      'created_at': instance.createdAt,
      'district': instance.district,
      'organizations': instance.organizations,
    };

_MentorRequestDto _$MentorRequestDtoFromJson(Map<String, dynamic> json) =>
    _MentorRequestDto(
      id: _id(json['id']),
      userFullName: json['user_full_name'] as String?,
      userEmail: json['user_email'] as String?,
      muid: json['muid'] as String?,
      reason: json['reason'] as String?,
      mentorTier: json['mentor_tier'] as String?,
      orgName: json['org_name'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$MentorRequestDtoToJson(_MentorRequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_full_name': instance.userFullName,
      'user_email': instance.userEmail,
      'muid': instance.muid,
      'reason': instance.reason,
      'mentor_tier': instance.mentorTier,
      'org_name': instance.orgName,
      'created_at': instance.createdAt,
    };

_TaskRequestDto _$TaskRequestDtoFromJson(Map<String, dynamic> json) =>
    _TaskRequestDto(
      id: _id(json['id']),
      title: json['title'] as String? ?? '',
      karma: json['karma'] == null ? 0 : _int(json['karma']),
      hashtag: json['hashtag'] as String?,
      description: json['description'] as String?,
      ig: json['ig'] as Map<String, dynamic>?,
      type: json['type'] as Map<String, dynamic>?,
      requestedBy: json['requested_by'] as Map<String, dynamic>?,
      companyName: json['company_name'] as String?,
      requestedAt: json['requested_at'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$TaskRequestDtoToJson(_TaskRequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'karma': instance.karma,
      'hashtag': instance.hashtag,
      'description': instance.description,
      'ig': instance.ig,
      'type': instance.type,
      'requested_by': instance.requestedBy,
      'company_name': instance.companyName,
      'requested_at': instance.requestedAt,
      'created_at': instance.createdAt,
    };

_OrganisationRequestDto _$OrganisationRequestDtoFromJson(
  Map<String, dynamic> json,
) => _OrganisationRequestDto(
  id: _id(json['id']),
  title: json['title'] as String? ?? '',
  orgType: json['org_type'] as String? ?? '',
  graduationYear: _intOrNull(json['graduation_year']),
  department: json['department'] as String?,
  createdBy: json['created_by'] as String?,
  createdByMuid: json['created_by_muid'] as String?,
  createdByEmail: json['created_by_email'] as String?,
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$OrganisationRequestDtoToJson(
  _OrganisationRequestDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'org_type': instance.orgType,
  'graduation_year': instance.graduationYear,
  'department': instance.department,
  'created_by': instance.createdBy,
  'created_by_muid': instance.createdByMuid,
  'created_by_email': instance.createdByEmail,
  'created_at': instance.createdAt,
};

_IgRequestDto _$IgRequestDtoFromJson(Map<String, dynamic> json) =>
    _IgRequestDto(
      id: _id(json['id']),
      name: json['name'] as String? ?? '',
      code: json['code'] as String?,
      category: json['category'] as String?,
      about: json['about'] as String?,
      requesterName: json['requester_name'] as String?,
      requesterMuid: json['requester_muid'] as String?,
      createdBy: json['created_by'] as String?,
      companyName: json['company_name'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$IgRequestDtoToJson(_IgRequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'category': instance.category,
      'about': instance.about,
      'requester_name': instance.requesterName,
      'requester_muid': instance.requesterMuid,
      'created_by': instance.createdBy,
      'company_name': instance.companyName,
      'created_at': instance.createdAt,
    };

_OrganisationOptionDto _$OrganisationOptionDtoFromJson(
  Map<String, dynamic> json,
) => _OrganisationOptionDto(
  id: _id(json['id']),
  title: json['title'] as String? ?? '',
  district: json['district'] as String?,
  state: json['state'] as String?,
);

Map<String, dynamic> _$OrganisationOptionDtoToJson(
  _OrganisationOptionDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'district': instance.district,
  'state': instance.state,
};
