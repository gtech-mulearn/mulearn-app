import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';

part 'admin_member_dtos.freezed.dart';
part 'admin_member_dtos.g.dart';

String? _text(String? v) {
  final t = v?.trim() ?? '';
  return t.isEmpty ? null : t;
}

/// One row of `dashboard/user/` (`UserDashboardSerializer`). `karma` and
/// `level` are null for someone without a wallet or level yet.
@freezed
abstract class AdminMemberRowDto with _$AdminMemberRowDto {
  const factory AdminMemberRowDto({
    required String id,
    @Default('') String fullName,
    @Default('') String muid,
    int? karma,
    String? level,
  }) = _AdminMemberRowDto;

  const AdminMemberRowDto._();

  factory AdminMemberRowDto.fromJson(Map<String, dynamic> json) =>
      _$AdminMemberRowDtoFromJson(json);

  AdminMemberRow toDomain() => AdminMemberRow(
    id: id,
    fullName: fullName.trim(),
    muid: muid.trim(),
    karma: karma,
    level: _text(level),
  );
}

/// `dashboard/user/<id>/` (`UserDetailsSerializer`), the fields the member
/// page uses. `role` holds role ids, one per role link (verified or not).
@freezed
abstract class MemberDetailDto with _$MemberDetailDto {
  const factory MemberDetailDto({
    required String userId,
    @Default('') String fullName,
    @Default('') String email,
    @Default(<String>[]) List<String> role,
  }) = _MemberDetailDto;

  factory MemberDetailDto.fromJson(Map<String, dynamic> json) =>
      _$MemberDetailDtoFromJson(json);
}

/// One row of `dashboard/user/verification/` (`UserVerificationSerializer`):
/// a role link waiting for approval.
@freezed
abstract class PendingRoleLinkDto with _$PendingRoleLinkDto {
  const factory PendingRoleLinkDto({
    @Default('') String userId,
    @Default('') String roleId,
    @Default(false) bool verified,
  }) = _PendingRoleLinkDto;

  factory PendingRoleLinkDto.fromJson(Map<String, dynamic> json) =>
      _$PendingRoleLinkDtoFromJson(json);
}

/// One row of `dashboard/roles/` (`RoleDashboardSerializer`).
@freezed
abstract class AdminRoleDto with _$AdminRoleDto {
  const factory AdminRoleDto({required String id, @Default('') String title}) =
      _AdminRoleDto;

  const AdminRoleDto._();

  factory AdminRoleDto.fromJson(Map<String, dynamic> json) =>
      _$AdminRoleDtoFromJson(json);

  AdminRole toDomain() => AdminRole(id: id, title: title.trim());
}

/// An organisation in a `dashboard/user/search/` row.
@freezed
abstract class MemberOrganisationDto with _$MemberOrganisationDto {
  const factory MemberOrganisationDto({
    required String id,
    @Default('') String title,
    String? code,
    String? orgType,
  }) = _MemberOrganisationDto;

  const MemberOrganisationDto._();

  factory MemberOrganisationDto.fromJson(Map<String, dynamic> json) =>
      _$MemberOrganisationDtoFromJson(json);

  MemberOrganisation toDomain() => MemberOrganisation(
    id: id,
    title: title.trim(),
    code: _text(code),
    type: _text(orgType),
  );
}

/// An interest group in a `dashboard/user/search/` row.
@freezed
abstract class MemberInterestGroupDto with _$MemberInterestGroupDto {
  const factory MemberInterestGroupDto({@Default('') String name}) =
      _MemberInterestGroupDto;

  factory MemberInterestGroupDto.fromJson(Map<String, dynamic> json) =>
      _$MemberInterestGroupDtoFromJson(json);
}

/// One row of `dashboard/user/search/` (`UserBasicDetailsSerializer`): where
/// the person belongs, with names.
@freezed
abstract class MemberSearchRowDto with _$MemberSearchRowDto {
  const factory MemberSearchRowDto({
    required String id,
    @Default(<MemberOrganisationDto>[])
    List<MemberOrganisationDto> organizations,
    @Default(<MemberInterestGroupDto>[])
    List<MemberInterestGroupDto> interestGroups,
  }) = _MemberSearchRowDto;

  const MemberSearchRowDto._();

  factory MemberSearchRowDto.fromJson(Map<String, dynamic> json) =>
      _$MemberSearchRowDtoFromJson(json);

  MemberLinks toDomain() => MemberLinks(
    organisations: [
      for (final o in organizations)
        if (o.title.trim().isNotEmpty) o.toDomain(),
    ],
    interestGroups: [for (final g in interestGroups) ?_text(g.name)],
  );
}
