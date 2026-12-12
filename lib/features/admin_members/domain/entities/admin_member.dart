import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_member.freezed.dart';

/// One person in the members list (`dashboard/user/`,
/// `UserDashboardSerializer`). The list carries no roles or organisations;
/// the member's page loads those.
@freezed
abstract class AdminMemberRow with _$AdminMemberRow {
  const factory AdminMemberRow({
    required String id,
    required String fullName,
    required String muid,
    int? karma,

    /// The API's level name ("lvl3").
    String? level,
  }) = _AdminMemberRow;

  const AdminMemberRow._();

  /// The name to show; the muID when the name is blank.
  String get displayName => fullName.isEmpty ? muid : fullName;
}

/// One page of the members list and how many members match in all.
typedef AdminMemberPage = ({
  List<AdminMemberRow> items,
  bool hasNext,
  int count,
});

/// A role on the platform (`dashboard/roles/`).
@freezed
abstract class AdminRole with _$AdminRole {
  const factory AdminRole({required String id, required String title}) =
      _AdminRole;
}

/// A role a member holds. [verified] is false while the role waits for an
/// Admin's approval.
@freezed
abstract class MemberRole with _$MemberRole {
  const factory MemberRole({required String roleId, required bool verified}) =
      _MemberRole;
}

/// One member as an Admin sees them: `user/<id>/` (name, email and the ids
/// of their roles), with their muID, karma and level from the members list
/// and which of their roles still wait for approval. [muid] is null when the
/// list doesn't find them.
@freezed
abstract class AdminMember with _$AdminMember {
  const factory AdminMember({
    required String id,
    required String fullName,
    required String email,
    required List<MemberRole> roles,
    String? muid,
    int? karma,
    String? level,
  }) = _AdminMember;

  const AdminMember._();

  /// The name to show; the muID or email when the name is blank.
  String get displayName => fullName.isNotEmpty ? fullName : muid ?? email;
}

/// An organisation a member is linked to (college, company, community or
/// school).
@freezed
abstract class MemberOrganisation with _$MemberOrganisation {
  const factory MemberOrganisation({
    required String id,
    required String title,
    String? code,

    /// The backend's `org_type` ("College").
    String? type,
  }) = _MemberOrganisation;
}

/// Where a member belongs: their organisations and their interest groups
/// (by name).
@freezed
abstract class MemberLinks with _$MemberLinks {
  const factory MemberLinks({
    required List<MemberOrganisation> organisations,
    required List<String> interestGroups,
  }) = _MemberLinks;
}
