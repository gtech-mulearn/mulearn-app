// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_member_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminMemberRowDto _$AdminMemberRowDtoFromJson(Map<String, dynamic> json) =>
    _AdminMemberRowDto(
      id: json['id'] as String,
      fullName: json['full_name'] as String? ?? '',
      muid: json['muid'] as String? ?? '',
      karma: (json['karma'] as num?)?.toInt(),
      level: json['level'] as String?,
    );

Map<String, dynamic> _$AdminMemberRowDtoToJson(_AdminMemberRowDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'muid': instance.muid,
      'karma': instance.karma,
      'level': instance.level,
    };

_MemberDetailDto _$MemberDetailDtoFromJson(Map<String, dynamic> json) =>
    _MemberDetailDto(
      userId: json['user_id'] as String,
      fullName: json['full_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role:
          (json['role'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$MemberDetailDtoToJson(_MemberDetailDto instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'full_name': instance.fullName,
      'email': instance.email,
      'role': instance.role,
    };

_PendingRoleLinkDto _$PendingRoleLinkDtoFromJson(Map<String, dynamic> json) =>
    _PendingRoleLinkDto(
      userId: json['user_id'] as String? ?? '',
      roleId: json['role_id'] as String? ?? '',
      verified: json['verified'] as bool? ?? false,
    );

Map<String, dynamic> _$PendingRoleLinkDtoToJson(_PendingRoleLinkDto instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'role_id': instance.roleId,
      'verified': instance.verified,
    };

_AdminRoleDto _$AdminRoleDtoFromJson(Map<String, dynamic> json) =>
    _AdminRoleDto(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
    );

Map<String, dynamic> _$AdminRoleDtoToJson(_AdminRoleDto instance) =>
    <String, dynamic>{'id': instance.id, 'title': instance.title};

_MemberOrganisationDto _$MemberOrganisationDtoFromJson(
  Map<String, dynamic> json,
) => _MemberOrganisationDto(
  id: json['id'] as String,
  title: json['title'] as String? ?? '',
  code: json['code'] as String?,
  orgType: json['org_type'] as String?,
);

Map<String, dynamic> _$MemberOrganisationDtoToJson(
  _MemberOrganisationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'code': instance.code,
  'org_type': instance.orgType,
};

_MemberInterestGroupDto _$MemberInterestGroupDtoFromJson(
  Map<String, dynamic> json,
) => _MemberInterestGroupDto(name: json['name'] as String? ?? '');

Map<String, dynamic> _$MemberInterestGroupDtoToJson(
  _MemberInterestGroupDto instance,
) => <String, dynamic>{'name': instance.name};

_MemberSearchRowDto _$MemberSearchRowDtoFromJson(Map<String, dynamic> json) =>
    _MemberSearchRowDto(
      id: json['id'] as String,
      organizations:
          (json['organizations'] as List<dynamic>?)
              ?.map(
                (e) =>
                    MemberOrganisationDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <MemberOrganisationDto>[],
      interestGroups:
          (json['interest_groups'] as List<dynamic>?)
              ?.map(
                (e) =>
                    MemberInterestGroupDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <MemberInterestGroupDto>[],
    );

Map<String, dynamic> _$MemberSearchRowDtoToJson(_MemberSearchRowDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'organizations': instance.organizations,
      'interest_groups': instance.interestGroups,
    };
