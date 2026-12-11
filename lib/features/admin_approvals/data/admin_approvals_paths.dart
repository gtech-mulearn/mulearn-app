import 'package:mulearn_app/core/admin/approval_paths.dart';

/// Where the Approvals inbox sends its decisions. The lists it reads are in
/// core ([ApprovalPaths]), shared with the count on the Admin home.
abstract final class AdminApprovalsPaths {
  const AdminApprovalsPaths._();

  /// A role request (`UserVerificationAPI`): `PATCH {verified: true}`
  /// grants the role; `DELETE` removes the request.
  static String roleRequest(String linkId) =>
      '${ApprovalPaths.roleRequests}$linkId/';

  /// `PATCH {status: APPROVED}`, or `{status: REJECTED, verification_note}`
  /// (`MentorVerifyAPI`), for new applications and affiliation changes.
  static String mentorVerify(String applicationId) =>
      '/api/v1/dashboard/mentor/verify/$applicationId/';

  /// `PATCH {action: approve | reject | request_changes, reason}`
  /// (`AdminTaskApprovalAPI`); `reason` is required but for approve.
  static String taskReview(String taskId) =>
      '/api/v1/dashboard/task/$taskId/review/';

  /// `POST {verified: true, org_id}` (the directory entry it maps to, which
  /// the backend requires) or `{verified: false}` (`VerifyOrganizationAPI`).
  static String organisationVerify(String requestId) =>
      '/api/v1/dashboard/organisation/verify/$requestId/';

  /// `PATCH {status: active | rejected}` (`InterestGroupRequestAPI`).
  static String igRequest(String igId) => '${ApprovalPaths.igRequests}$igId/';

  /// The directory's organisations of one type, `?search=&perPage=`, rows
  /// under `data` (`InstitutionAPI`).
  static String organisations(String orgType) =>
      '/api/v1/dashboard/organisation/institutes/${orgType.toLowerCase()}/';
}
