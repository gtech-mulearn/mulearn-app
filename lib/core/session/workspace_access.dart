import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/session/management_capabilities.dart';
import 'package:mulearn_app/core/session/mentor_application.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/session/role_titles.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workspace_access.freezed.dart';
part 'workspace_access.g.dart';

/// Whether the user gets a role workspace: not at all, a "pending
/// verification" banner instead, or the workspace itself.
enum WorkspaceState { hidden, pending, open }

/// Which role workspaces the signed-in user sees. The single place this is
/// decided; Home, Profile and the workspace routes only read it. The backend
/// still authorises every request.
@freezed
abstract class WorkspaceAccess with _$WorkspaceAccess {
  const factory WorkspaceAccess({
    required WorkspaceState mentor,
    required WorkspaceState campus,
    required WorkspaceState enablerCampuses,

    /// Campus Lead held **and** verified: college-link approvals and
    /// collaboration invites (backend `role_required([Admin, Campus Lead])`).
    required bool campusLead,

    /// Zonal / District Campus Lead: their region's read-only dashboard,
    /// open once the role is verified, a banner while it isn't.
    @Default(WorkspaceState.hidden) WorkspaceState zonal,
    @Default(WorkspaceState.hidden) WorkspaceState district,

    /// The intern workspace: tasks, timesheets, leave and monthly reviews,
    /// open once the Intern role is verified (backend
    /// `role_required([Intern])` on `intern/`).
    @Default(WorkspaceState.hidden) WorkspaceState intern,

    /// Campus Lead or Lead Enabler held **and** verified: start, edit and
    /// remove the campus's IG chapters (backend `role_required([Campus Lead,
    /// Lead Enabler])` on `ig-chapters/`).
    @Default(false) bool campusChapters,

    /// Every campus role held but not verified yet, in naming order. Each
    /// gets its own banner, even when another held role opens the campus
    /// (the dashboard checks Enabler verification on its own).
    @Default(<String>[]) List<String> pendingCampusRoles,

    /// The Admin workspace (docs/admin-workspace.md): open when at least one
    /// [AdminTool] is, pending while an admin-type role is held but not yet
    /// verified (and nothing is open), hidden otherwise.
    @Default(WorkspaceState.hidden) WorkspaceState admin,

    /// The Admin workspace tools this user can use. Each is one row on the
    /// Admin home and one set of routes.
    @Default(<AdminTool>{}) Set<AdminTool> adminTools,

    /// Admin-type roles held but not verified yet ("Fellow", "Admins"), in
    /// the order the pending banner prefers.
    @Default(<String>[]) List<String> pendingAdminRoles,

    /// Whether the signed-in user is a verified Admin.
    @Default(false) bool isVerifiedAdmin,

    /// Dynamic management capabilities granted to the user or their roles.
    @Default(<String>[]) List<String> dynamicTypes,
  }) = _WorkspaceAccess;

  const WorkspaceAccess._();

  /// Whether this user has access to a dynamic management capability.
  bool hasCapability(String capability) =>
      isVerifiedAdmin || dynamicTypes.contains(capability);

  /// One Admin tool's state, for its row and its routes' [WorkspaceGate]: open
  /// when granted; pending while the Admin workspace itself is pending (so the
  /// screen shows the verification banner); hidden otherwise.
  WorkspaceState tool(AdminTool tool) => adminTools.contains(tool)
      ? WorkspaceState.open
      : admin == WorkspaceState.pending
      ? WorkspaceState.pending
      : WorkspaceState.hidden;
}

/// The Admin workspace's tools, in the order the Admin home lists them.
///
/// Who gets each follows the backend's own checks on `dev`; an admin-type
/// role counts only once it is verified, as the app has always required for
/// Admins (so no row leads to a 403). The backend still decides every request.
enum AdminTool {
  /// Role, mentor, task, organisation and IG requests. Verified Admin.
  approvals,

  /// Find members; add or remove their roles. Verified Admin.
  members,

  /// Colleges, companies and communities. Verified Admin.
  organisations,

  /// Edit, activate and deactivate Interest Groups. Admin or IG Lead.
  interestGroups,

  /// Tasks: list, edit, activate. Admin, Fellow or Associate.
  tasks,

  /// Issue and manage karma vouchers. Admin, Fellow or Associate.
  karmaVouchers,

  /// Award and revoke achievements. Admin or granted Achievement Management.
  achievements,

  /// In-app announcements. Admin or granted Push Notifications.
  announcements,

  /// Push campaigns and delivery. Admin or granted Push Notifications.
  pushCampaigns,

  /// `mulearn.org/r/…` links and their clicks. Admin, Fellow or Associate.
  shortLinks,

  /// Who sent which announcement or push. Admin or granted Push
  /// Notifications.
  sentHistory,

  /// Push engine settings. Verified Admin.
  pushSettings,

  /// Recent backend errors. Admin, Fellow or Tech Team.
  errorLog,
}

/// The campus workspace's roles, in banner-naming order: the backend's
/// `campus_staff_required` and the dashboard's `CAMPUS_MANAGEMENT_ROLES`.
/// Zonal and District Campus Leads are not campus staff.
const _campusRoles = [
  RoleTitles.campusLead,
  RoleTitles.leadEnabler,
  RoleTitles.enabler,
];
const _enablerRoles = [RoleTitles.leadEnabler, RoleTitles.enabler];

/// Roles that can open Admin tools once verified.
const _adminRoles = [
  RoleTitles.admin,
  RoleTitles.fellow,
  RoleTitles.associate,
  RoleTitles.techTeam,
  RoleTitles.igLead,
];

/// Roles whose workspace / capability checks read `role_verification`.
const _verifiedRoles = [
  ..._campusRoles,
  RoleTitles.zonalCampusLead,
  RoleTitles.districtCampusLead,
  RoleTitles.intern,
  ..._adminRoles,
];

/// Mentor: open with an APPROVED application and a verified Mentor role,
/// pending while one is PENDING (the dashboard's banner rule) or while the
/// role is unverified. Since backend 7a3dbf50 (2026-12-16) every mentor
/// endpoint checks the verified role, not the token, so an approved mentor
/// whose Mentor `role_verification` row is still false (seen on dev, where
/// it stayed false after approval) gets a refusal from each of them; a
/// pending workspace says so instead of failing screens. REJECTED and
/// GRANT_REVOKED show nothing: "awaiting admin approval" would be untrue.
///
/// Campus, regional (Zonal / District Campus Lead) and Intern roles: open
/// when a held role is verified in [roleVerified] (lower-case titles, as the
/// dashboard compares them), pending otherwise.
WorkspaceAccess deriveWorkspaceAccess({
  required List<String> roles,
  required List<MentorApplication> mentorApplications,
  required Map<String, bool> roleVerified,
  List<String> dynamicTypes = const [],
}) {
  bool verified(String role) => roleVerified[role.toLowerCase()] ?? false;

  WorkspaceState roleState(List<String> titles) {
    final held = titles.where(roles.contains).toList();
    if (held.isEmpty) return WorkspaceState.hidden;
    return held.any(verified) ? WorkspaceState.open : WorkspaceState.pending;
  }

  WorkspaceState mentor() {
    if (!roles.contains(RoleTitles.mentor)) return WorkspaceState.hidden;
    final statuses = mentorApplications
        .map((a) => a.status.toUpperCase())
        .toSet();
    if (statuses.contains('APPROVED')) {
      return verified(RoleTitles.mentor)
          ? WorkspaceState.open
          : WorkspaceState.pending;
    }
    if (statuses.contains('PENDING')) return WorkspaceState.pending;
    return WorkspaceState.hidden;
  }

  bool holdsVerified(String role) => roles.contains(role) && verified(role);
  bool anyVerified(List<String> titles) => titles.any(holdsVerified);
  final isAdmin = holdsVerified(RoleTitles.admin);
  bool granted(String capability) =>
      isAdmin || dynamicTypes.contains(capability);

  final adminTools = <AdminTool>{
    if (isAdmin) ...{
      AdminTool.approvals,
      AdminTool.members,
      AdminTool.organisations,
      AdminTool.pushSettings,
    },
    if (anyVerified(const [RoleTitles.admin, RoleTitles.igLead]))
      AdminTool.interestGroups,
    if (anyVerified(const [
      RoleTitles.admin,
      RoleTitles.fellow,
      RoleTitles.associate,
    ])) ...{
      AdminTool.tasks,
      AdminTool.karmaVouchers,
      AdminTool.shortLinks,
    },
    if (anyVerified(const [
      RoleTitles.admin,
      RoleTitles.fellow,
      RoleTitles.techTeam,
    ]))
      AdminTool.errorLog,
    if (granted(ManagementCapabilities.achievementManagement))
      AdminTool.achievements,
    if (granted(ManagementCapabilities.pushNotifications)) ...{
      AdminTool.announcements,
      AdminTool.pushCampaigns,
      AdminTool.sentHistory,
    },
  };
  final admin = adminTools.isNotEmpty
      ? WorkspaceState.open
      : _adminRoles.any(roles.contains)
      ? WorkspaceState.pending
      : WorkspaceState.hidden;

  return WorkspaceAccess(
    mentor: mentor(),
    campus: roleState(_campusRoles),
    enablerCampuses: roleState(_enablerRoles),
    zonal: roleState(const [RoleTitles.zonalCampusLead]),
    district: roleState(const [RoleTitles.districtCampusLead]),
    intern: roleState(const [RoleTitles.intern]),
    campusLead:
        roles.contains(RoleTitles.campusLead) &&
        verified(RoleTitles.campusLead),
    campusChapters: [
      RoleTitles.campusLead,
      RoleTitles.leadEnabler,
    ].any((r) => roles.contains(r) && verified(r)),
    pendingCampusRoles: [
      for (final role in _campusRoles)
        if (roles.contains(role) && !verified(role)) role,
    ],
    admin: admin,
    adminTools: adminTools,
    pendingAdminRoles: [
      for (final role in _adminRoles)
        if (roles.contains(role) && !verified(role)) role,
    ],
    isVerifiedAdmin: isAdmin,
    dynamicTypes: dynamicTypes,
  );
}

/// The pending role a pending workspace names: for an Enabler workspace an
/// enabler role, otherwise the first pending campus role. Null when none.
String? pendingRoleFor(
  WorkspaceAccess access, {
  required bool enablerWorkspace,
}) {
  final candidates = enablerWorkspace ? _enablerRoles : _campusRoles;
  return candidates.where(access.pendingCampusRoles.contains).firstOrNull;
}

/// The profile's `role_verification: [{role, is_verified}]` as lower-case
/// role → verified. Rows without a role or a boolean are skipped.
Map<String, bool> parseRoleVerification(Object? raw) {
  if (raw is! List) return const {};
  return {
    for (final row in raw)
      if (row is Map && row['role'] is String && row['is_verified'] is bool)
        (row['role'] as String).toLowerCase(): row['is_verified'] as bool,
  };
}

/// The signed-in user's role verification, read from the shared profile.
@Riverpod(keepAlive: true, retry: noRetry)
Future<Map<String, bool>> roleVerification(Ref ref) async {
  final payload = await ref.watch(myProfilePayloadProvider.future);
  return parseRoleVerification(payload['role_verification']);
}

/// [WorkspaceAccess] for the signed-in user; `null` when signed out. The
/// profile is read only when needed for role verification: for a role that
/// needs it, or a Mentor with an approved application.
@Riverpod(keepAlive: true, retry: noRetry)
Future<WorkspaceAccess?> workspaceAccess(Ref ref) async {
  final user = await ref.watch(currentUserProvider.future);
  if (user == null) return null;
  final applications = await ref.watch(mentorApplicationsProvider.future);
  final needsVerification =
      _verifiedRoles.any(user.roles.contains) ||
      (user.roles.contains(RoleTitles.mentor) &&
          applications.any((a) => a.status.toUpperCase() == 'APPROVED'));
  final verified = needsVerification
      ? await ref.watch(roleVerificationProvider.future)
      : const <String, bool>{};
  return deriveWorkspaceAccess(
    roles: user.roles,
    mentorApplications: applications,
    roleVerified: verified,
    dynamicTypes: user.dynamicType,
  );
}
