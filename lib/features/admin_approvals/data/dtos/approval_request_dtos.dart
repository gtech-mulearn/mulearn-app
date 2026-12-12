import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/session/mentor_application.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';

part 'approval_request_dtos.freezed.dart';
part 'approval_request_dtos.g.dart';

/// Ids arrive as strings, but nothing breaks if one is a number.
String _id(Object? v) => v == null ? '' : '$v';

int? _intOrNull(Object? v) => switch (v) {
  final num n => n.toInt(),
  final String s => int.tryParse(s.trim()),
  _ => null,
};

int _int(Object? v) => _intOrNull(v) ?? 0;

/// Trimmed, or null when blank.
String? _text(Object? v) {
  if (v == null) return null;
  final s = '$v'.trim();
  return s.isEmpty ? null : s;
}

DateTime? _time(String? v) =>
    v == null || v.isEmpty ? null : DateTime.tryParse(v)?.toUtc();

/// One row of `user/verification/` (`UserVerificationSerializer`).
@freezed
abstract class RoleRequestDto with _$RoleRequestDto {
  const factory RoleRequestDto({
    @JsonKey(fromJson: _id) required String id,
    @Default('') String roleTitle,
    String? fullName,
    String? muid,
    String? email,
    String? mobile,
    String? createdAt,
    Map<String, dynamic>? district,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> organizations,
  }) = _RoleRequestDto;

  const RoleRequestDto._();

  factory RoleRequestDto.fromJson(Map<String, dynamic> json) =>
      _$RoleRequestDtoFromJson(json);

  RoleRequest toDomain() => RoleRequest(
    id: id,
    fullName: _text(fullName) ?? '',
    muid: _text(muid) ?? '',
    role: roleTitle,
    requestedAt: _time(createdAt),
    email: _text(email),
    mobile: _text(mobile),
    organisations: [
      for (final org in organizations)
        if (_text(org['org_title']) case final title?) title,
    ],
    district: _text(district?['name']),
  );
}

/// One row of `mentor/list/` or `mentor/change-requests/`
/// (`MentorApplicationListSerializer`).
@freezed
abstract class MentorRequestDto with _$MentorRequestDto {
  const factory MentorRequestDto({
    @JsonKey(fromJson: _id) required String id,
    String? userFullName,
    String? userEmail,
    String? muid,
    String? reason,
    String? mentorTier,
    String? orgName,
    String? createdAt,
  }) = _MentorRequestDto;

  const MentorRequestDto._();

  factory MentorRequestDto.fromJson(Map<String, dynamic> json) =>
      _$MentorRequestDtoFromJson(json);

  /// [isChange] for a row of `mentor/change-requests/`.
  MentorRequest toDomain({required bool isChange}) => MentorRequest(
    id: id,
    fullName: _text(userFullName) ?? '',
    muid: _text(muid) ?? '',
    // The backend's fourth tier, plain `MENTOR`, has no app label.
    tier: MentorTier.parse(mentorTier)?.label ?? 'Mentor',
    requestedAt: _time(createdAt),
    email: _text(userEmail),
    organisation: _text(orgName),
    reason: _text(reason),
    isChange: isChange,
  );
}

/// One row of `task/pending/` (`TaskAdminApprovalSerializer`).
@freezed
abstract class TaskRequestDto with _$TaskRequestDto {
  const factory TaskRequestDto({
    @JsonKey(fromJson: _id) required String id,
    @Default('') String title,
    @JsonKey(fromJson: _int) @Default(0) int karma,
    String? hashtag,
    String? description,
    Map<String, dynamic>? ig,
    Map<String, dynamic>? type,
    Map<String, dynamic>? requestedBy,
    String? companyName,
    String? requestedAt,
    String? createdAt,
  }) = _TaskRequestDto;

  const TaskRequestDto._();

  factory TaskRequestDto.fromJson(Map<String, dynamic> json) =>
      _$TaskRequestDtoFromJson(json);

  TaskRequest toDomain() => TaskRequest(
    id: id,
    title: title.trim(),
    karma: karma,
    requestedAt: _time(requestedAt) ?? _time(createdAt),
    hashtag: _text(hashtag),
    description: _text(description),
    interestGroup: _text(ig?['name']),
    type: _text(type?['title']),
    requester: _text(requestedBy?['full_name']),
    requesterId: _text(requestedBy?['id']),
    company: _text(companyName),
  );
}

/// One row of `organisation/verify/list/`
/// (`UnverifiedOrganizationsSerializer`).
@freezed
abstract class OrganisationRequestDto with _$OrganisationRequestDto {
  const factory OrganisationRequestDto({
    @JsonKey(fromJson: _id) required String id,
    @Default('') String title,
    @Default('') String orgType,
    @JsonKey(fromJson: _intOrNull) int? graduationYear,
    String? department,
    String? createdBy,
    String? createdByMuid,
    String? createdByEmail,
    String? createdAt,
  }) = _OrganisationRequestDto;

  const OrganisationRequestDto._();

  factory OrganisationRequestDto.fromJson(Map<String, dynamic> json) =>
      _$OrganisationRequestDtoFromJson(json);

  OrganisationRequest toDomain() => OrganisationRequest(
    id: id,
    title: title.trim(),
    orgType: orgType,
    requestedAt: _time(createdAt),
    department: _text(department),
    graduationYear: graduationYear,
    requester: _text(createdBy),
    requesterMuid: _text(createdByMuid),
    requesterEmail: _text(createdByEmail),
  );
}

/// One row of `ig/request/` (`InterestGroupRequestGetSerializer`).
@freezed
abstract class IgRequestDto with _$IgRequestDto {
  const factory IgRequestDto({
    @JsonKey(fromJson: _id) required String id,
    @Default('') String name,
    String? code,
    String? category,
    String? about,
    String? requesterName,
    String? requesterMuid,
    String? createdBy,
    String? companyName,
    String? createdAt,
  }) = _IgRequestDto;

  const IgRequestDto._();

  factory IgRequestDto.fromJson(Map<String, dynamic> json) =>
      _$IgRequestDtoFromJson(json);

  IgRequest toDomain() => IgRequest(
    id: id,
    name: name.trim(),
    requestedAt: _time(createdAt),
    code: _text(code),
    category: _text(category),
    about: _text(about),
    requester: _text(requesterName) ?? _text(createdBy),
    requesterMuid: _text(requesterMuid),
    company: _text(companyName),
  );
}

/// One row of `organisation/institutes/<type>/` (`InstitutionSerializer`).
@freezed
abstract class OrganisationOptionDto with _$OrganisationOptionDto {
  const factory OrganisationOptionDto({
    @JsonKey(fromJson: _id) required String id,
    @Default('') String title,
    String? district,
    String? state,
  }) = _OrganisationOptionDto;

  const OrganisationOptionDto._();

  factory OrganisationOptionDto.fromJson(Map<String, dynamic> json) =>
      _$OrganisationOptionDtoFromJson(json);

  OrganisationOption toDomain() {
    final place = [?_text(district), ?_text(state)];
    return (
      id: id,
      title: title.trim(),
      place: place.isEmpty ? null : place.join(', '),
    );
  }
}
