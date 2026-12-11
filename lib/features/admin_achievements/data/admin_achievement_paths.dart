/// The dashboard's achievement endpoints this tool uses
/// (`api/dashboard/achievement/urls.py`). On `dev`, manual-issue, revoke
/// and issued-log need a verified Admin or the Achievement Management
/// grant (`capability_required`); list needs only a signed-in member.
abstract final class AdminAchievementPaths {
  const AdminAchievementPaths._();

  /// `GET`: every achievement (`AchievementSerializer`), not paged.
  static const String list = '/api/v1/dashboard/achievement/list/';

  /// `POST {muid, achievement_id}`: issues it, skipping the rules.
  static const String manualIssue =
      '/api/v1/dashboard/achievement/manual-issue/';

  /// `POST {muid, achievement_id, reason}`: deletes the member's log entry
  /// and writes the reason to the audit log.
  static const String revoke = '/api/v1/dashboard/achievement/revoke/';

  /// `GET ?pageIndex=&perPage=&sortBy=`: `{data, pagination}` of
  /// `{id, muid, user_name, achievement_name, is_issued, created_at,
  /// issued_by}`.
  static const String issuedLog = '/api/v1/dashboard/achievement/issued-log/';
}
