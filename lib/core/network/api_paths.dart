/// Backend endpoint paths (relative to the flavor base URL).
///
/// Centralized so a backend path change touches one place. All paths are under
/// `/api/v1/` per the μLearn OpenAPI schema.
///
/// Confirmed against the live `mulearn-dashboard` frontend source (rules.md
/// §3/§9: verify against a real client rather than the OpenAPI guess) — the
/// generated schema typed the auth payload as an opaque object, which is why
/// this used to carry unconfirmed TODOs.
abstract final class ApiPaths {
  const ApiPaths._();

  /// Login with `emailOrMuid` + either `password` or `otp`.
  static const String userAuthentication = '/api/v1/auth/user-authentication/';

  /// Request an OTP for [userAuthentication]'s OTP mode.
  static const String requestOtp = '/api/v1/auth/request-otp/';

  /// SimpleJWT refresh proxy — body is `{"refreshToken": "..."}`.
  static const String refreshToken = '/api/v1/auth/get-access-token/';

  /// Authserver LogoutAPIView — `{"refreshToken": "..."}`; revokes every
  /// refresh token issued before it.
  static const String logout = '/api/v1/auth/logout/';

  /// `GET` — the signed-in user (`UserSerializer`): muid, name, roles (every
  /// role link, verified or not), `exist_in_guild`, profile pic, company.
  static const String userInfo = '/api/v1/dashboard/user/info/';

  /// `GET` — the signed-in user's mentor applications; 400 "No mentor
  /// requests found for your account." when there are none.
  static const String mentorStatus = '/api/v1/dashboard/mentor/status/';

  /// Request a password-reset email.
  static const String forgotPassword =
      '/api/v1/dashboard/user/forgot-password/';

  /// `POST {"token"}` in the path — verify a password-reset token is valid
  /// before showing the new-password form.
  static const String verifyResetToken =
      '/api/v1/dashboard/user/reset-password/verify-token/';

  /// `POST {"password"}` — reset the password using a verified token
  /// (token is a path segment, appended by the caller).
  static const String resetPassword = '/api/v1/dashboard/user/reset-password/';

  /// `POST {"id_token" | "idToken"}` — exchange a native Google Sign-In ID
  /// token for an app session. Confirmed against the real OpenAPI contract —
  /// a native token exchange, not the web-redirect flow the dashboard
  /// frontend uses.
  static const String googleMobileLogin = '/api/v1/auth/google-mobile/';

  /// `POST {"identity_token" | "identityToken", "email"?}` — exchange a
  /// native Sign in with Apple identity token for an app session.
  static const String appleMobileLogin = '/api/v1/auth/apple-mobile/';

  /// Current user's profile.
  static const String userProfile = '/api/v1/dashboard/profile/user-profile/';

  /// `GET` — another user's profile by muid. Same shape as [userProfile].
  /// Confirmed live.
  static String publicUserProfile(String muid) =>
      '/api/v1/dashboard/profile/user-profile/${Uri.encodeComponent(muid)}/';

  /// `GET` — another user's activity log by muid. Same shape as [userLog].
  static String publicUserLog(String muid) =>
      '/api/v1/dashboard/profile/user-log/${Uri.encodeComponent(muid)}/';

  /// `GET` — another user's level progress by muid. Same shape as
  /// [userLevels].
  static String publicUserLevels(String muid) =>
      '/api/v1/dashboard/profile/get-user-levels/${Uri.encodeComponent(muid)}/';

  /// `GET` — another user's social links by muid. Same shape as [socials].
  static String publicSocials(String muid) =>
      '/api/v1/dashboard/profile/socials/${Uri.encodeComponent(muid)}/';

  /// `GET` pre-fill payload for the edit-profile form; `PATCH` to save it —
  /// same path, different verb. Confirmed live: `{full_name, email, mobile,
  /// gender, dob, district, communities, department}`.
  static const String editableProfile = '/api/v1/dashboard/profile/';

  /// `GET` — activity log entries, `{task_name, karma, created_date}`, under
  /// a bare `response` array (no wrapper key).
  static const String userLog = '/api/v1/dashboard/profile/user-log/';

  /// `GET` — level progress with nested tasks, under a bare `response` array.
  static const String userLevels = '/api/v1/dashboard/profile/get-user-levels/';

  /// `GET` — the full browsable task catalog, under `response` as an object
  /// keyed by category: `start_journey`, `become_expert`, `events` (each a
  /// bare array of task objects). Confirmed live — publicly reachable even
  /// signed out, though `completed` presumably reflects the caller's own
  /// progress once a real session token is attached. Distinct from
  /// [userLevels]: that endpoint nests tasks under the user's own level
  /// progress; this one is the flat catalog the Tasks tab actually browses.
  static const String taskList = '/api/v1/dashboard/task/list/';

  /// `GET` — the current user's social links.
  static const String socials = '/api/v1/dashboard/profile/socials/';

  /// `PUT` — update the current user's social links.
  static const String socialsEdit = '/api/v1/dashboard/profile/socials/edit/';

  /// `GET /api/v1/dashboard/user/preferences/`; `PATCH` same path to update.
  static const String userPreferences = '/api/v1/dashboard/user/preferences/';

  /// `PATCH {"interest_group": string[]}` — update the user's interest
  /// groups.
  static const String editInterestGroups = '/api/v1/dashboard/profile/ig-edit/';

  /// `GET` — the full interest-group catalog, under
  /// `response.interestGroup` (note the singular, camelCase key). Each entry
  /// is the same rich shape as [interestGroupDetail] (about, leads, mentors,
  /// members count, etc.) — confirmed live (rules.md §3/§9), not the minimal
  /// `{id, name, category}` the reference dashboard's Zod schema implies.
  static const String interestGroupsList = '/api/v1/dashboard/ig/list/';

  /// `GET` — a single interest group's full detail, under
  /// `response.interestGroup` (singular object this time). Confirmed live:
  /// the role-gated `/api/v1/dashboard/ig/get/{id}/` 400s for a Student
  /// account ("You do not have the required role to access this page."),
  /// this public alternative is the one that actually works for browsing.
  static String interestGroupDetail(String id) => '/api/v1/public/ig/$id/';

  /// `GET`, no sign-in: community counts (`members`, `org_type_counts`,
  /// `enablers_mentors_count`, `ig_count`, `learning_circle_count`) for the
  /// pre-login arrival and Commons.
  static const String publicGlobalCount = '/api/v1/public/global-count/';

  /// `GET`, no sign-in: `{interestGroups: [{id, name, …}]}`.
  static const String publicInterestGroups = '/api/v1/public/ig/list/';

  /// `GET`, no sign-in: featured events, `{data: [...], pagination}`.
  static const String publicFeaturedEvents = '/api/v1/public/events/featured/';

  /// `POST {"current_password", "password"}` — change the password
  /// (ResetPasswordAPI); 400 "Current Password is incorrect" otherwise.
  static const String changePassword =
      '/api/v1/dashboard/profile/change-password/';

  /// `POST` — join an interest group. The server caps how many a learner may
  /// join (`max_interest_groups`): "Cannot join more than N interest groups".
  /// InterestGroupMembershipAPI.
  static String igJoin(String id) => '/api/v1/dashboard/ig/$id/join/';

  /// `DELETE` — leave an interest group.
  static String igLeave(String id) => '/api/v1/dashboard/ig/$id/leave/';

  /// `GET ?search=&pageIndex=&perPage=` — active jobs from verified
  /// companies (PublicJobAPI); carries `eligibility` when signed in.
  static const String jobsAll = '/api/v1/dashboard/company/jobs/all/';

  /// `POST {"resume_link", "cover_letter"?}` — apply (JobApplicationAPI).
  static String jobApply(String id) =>
      '/api/v1/dashboard/company/jobs/$id/apply/';

  /// `GET` — the learner's own applications (UserAppliedJobsAPI).
  static const String myJobApplications =
      '/api/v1/dashboard/company/applications/me/';

  /// `DELETE` — withdraw an application (soft; not when Selected).
  static String jobApplicationWithdraw(String id) =>
      '/api/v1/dashboard/company/applications/$id/withdraw/';

  /// `PATCH {"resume_link", "cover_letter"?}` — resubmit a rejected or
  /// withdrawn application.
  static String jobApplicationResubmit(String id) =>
      '/api/v1/dashboard/company/applications/$id/resubmit/';

  /// `PUT {"is_public": bool}` — toggle profile visibility.
  static const String shareUserProfile =
      '/api/v1/dashboard/profile/share-user-profile/';

  /// `GET`/`POST` (multipart, field `cover`)/`DELETE` — the cover photo.
  static const String coverPic = '/api/v1/dashboard/profile/cover-pic/';

  /// `POST` (multipart, fields `profile` + `user_id`) — the profile photo.
  static const String updateProfileImage =
      '/api/v1/dashboard/user/profile/update/';

  /// `PATCH {"org_id", "department_id"}` — change the user's college.
  static const String changeCollege =
      '/api/v1/dashboard/college/change-college/';

  /// `GET` — badges (completed TFP task titles) for [muid]. Confirmed live —
  /// no trailing slash, unlike almost every other endpoint here.
  static String badges(String muid) =>
      '/api/v1/dashboard/profile/badges/${Uri.encodeComponent(muid)}';

  /// `GET` — a user's earned achievements by [muid].
  static String userAchievements(String muid) =>
      '/api/v1/dashboard/achievement/list/user/${Uri.encodeComponent(muid)}/';

  /// `GET` — achievements the signed-in user can claim now.
  static const String achievementEligible =
      '/api/v1/dashboard/achievement/eligible/';

  /// `GET` — the rule engine's progress towards every achievement.
  static const String achievementProgress =
      '/api/v1/dashboard/achievement/progress/';

  /// `GET` — the achievement catalog (name, description, icon).
  static const String achievementCatalog =
      '/api/v1/dashboard/achievement/list/';

  /// `POST {}` — claim [id]; 400 "Achievement already claimed" or
  /// "Not eligible: …" otherwise.
  static String achievementClaim(String id) =>
      '/api/v1/dashboard/achievement/claim/$id/';

  /// `POST {"achievement_id", "vc_url"}` — save the VC URL after a
  /// successful QSeverse issuance (confusingly named `issueVC` in the
  /// reference client; it only persists a URL, the actual issuance is
  /// [qseverseIssueVc]).
  static const String saveIssuedVcUrl =
      '/api/v1/dashboard/achievement/issue-vc/';

  /// `POST {"subject_info", "credential_info", "template_id", "send_email"}`
  /// — the external QSeverse integration that actually issues the VC.
  static const String qseverseIssueVc =
      '/api/v1/integrations/qseverse/issue-vc/';

  /// `GET` — DIDs already connected/verified for [muid] via QSeverse.
  static String qseverseConnectedUsers(String muid) =>
      '/api/v1/integrations/qseverse/connected-users/search?key=muid&value=${Uri.encodeComponent(muid)}';

  // --- Search — confirmed live (rules.md §3/§9) ---

  /// `GET {"search", "role"?, "pageIndex", "perPage"}` — the same endpoint
  /// serves both general user search and mentor search; `role=mentor`
  /// filters server-side, confirmed live by comparing results with/without
  /// the param.
  static const String userSearch = '/api/v1/dashboard/user/search/';

  /// `GET ?search=&pageIndex=&perPage=` — campuses by type (InstitutionAPI):
  /// `college` or `school`; the dashboard's campus search queries both.
  static String institutes(String type) =>
      '/api/v1/dashboard/organisation/institutes/$type/';

  // --- Registration (rules.md §3/§9: confirmed against the live dashboard
  // frontend, not the OpenAPI schema) ---

  /// `GET ?code=` — the backend exchanges Discord's OAuth code (redirect
  /// `{FR_DOMAIN}/dashboard/connect-discord`) and adds the user to the
  /// server in the background (ConnectDiscordAPI).
  static const String connectDiscord = '/api/v1/register/connect-discord/';

  /// Create a new user account — student, mentor or enabler. Company accounts
  /// are created on the web dashboard (they need a verification document).
  static const String register = '/api/v1/register/';

  /// `GET` — list of roles, `{id, title}`, under `response.roles`. Role UUIDs
  /// are resolved by case-insensitive title match against this list.
  static const String registerRoles = '/api/v1/register/role/list/';

  /// `GET` — list of colleges, `{id, title}`, under `response.colleges`.
  /// Also reused by learning-circle creation (rules.md §2): confirmed live
  /// that `learningcircle/create/`'s `org` field validates against this id
  /// space specifically — `/api/v1/dashboard/college/`'s `id` (a different,
  /// analytics-row id space) 400s with "Invalid pk" there.
  static const String registerColleges = '/api/v1/register/colleges/';

  /// `GET` — list of departments, `{id, title}`, under `response.departments`.
  static const String registerDepartments = '/api/v1/register/department/list/';

  /// `GET` — list of companies, `{id, title}`, under `response.companies`.
  static const String registerCompanies = '/api/v1/register/company/list/';

  /// `GET` — list of countries, `{id, name}`, under `response.countries`.
  static const String registerCountries = '/api/v1/register/country/list/';

  /// `POST {"country": id}` — list of states, `{id, name}`, under
  /// `response.states`.
  static const String registerStates = '/api/v1/register/state/list/';

  /// `POST {"state": id}` — list of districts, `{id, name}`, under
  /// `response.districts`.
  static const String registerDistricts = '/api/v1/register/district/list/';

  /// `GET` — list of communities, `{id, title}`, under `response.communities`.
  static const String registerCommunities = '/api/v1/register/community/list/';

  /// `GET ?q=` — districts whose name, state or country matches, as a list of
  /// `{id, location}` ("Kottayam, Kerala, India"). `q` is required. Public.
  static const String registerLocationSearch = '/api/v1/register/location/';

  /// `POST {"district": id}` — colleges AND departments in a district (used
  /// by the college-change picker), `{id, title}` each, under
  /// `response.colleges`/`response.departments`. Distinct from
  /// [registerColleges] (unfiltered, singular-vs-plural path segment
  /// `college` not `colleges` — confirmed live, not a typo).
  static const String collegesByDistrict = '/api/v1/register/college/list/';

  /// `POST {"district": id}` — schools in a district, `{id, title}`, under
  /// `response.schools`.
  static const String schoolsByDistrict = '/api/v1/register/schools/list/';

  /// `POST` — link the just-registered user to an existing college/company.
  static const String selectOrganization =
      '/api/v1/dashboard/user/organization/';

  /// `POST` — submit a not-yet-listed college/company for admin review,
  /// linking the user to it.
  static const String createOrganization =
      '/api/v1/register/organization/create/';

  /// `POST {"domains": [...]}` — save chosen learning pathways.
  static const String selectDomains = '/api/v1/register/select-domains/';

  /// `POST {"endgoals": [...]}` — save chosen end goals.
  static const String selectEndgoals = '/api/v1/register/select-endgoals/';

  // --- Dashboard (home screen) — confirmed live (rules.md §3/§9) ---

  /// `GET` — the learner's week: `{stats, next_meeting, quick_action_counts}`
  /// (LearnerDashboardSummaryAPIView).
  static const String learnerSummary =
      '/api/v1/dashboard/home/learner/summary/';

  /// `GET` — featured events, under `response.data` with a `pagination`
  /// sibling key. Confirmed live: 5 items, `isNext: false` for this account,
  /// so the home screen's "featured" widget doesn't need load-more paging.
  static const String featuredEvents = '/api/v1/dashboard/events/featured/';

  /// `GET ?page=` — the full paginated event list, under `response.data`
  /// with a `pagination` sibling (`{count, totalPages, isNext, isPrev,
  /// nextPage}`). Confirmed live (rules.md §3/§9).
  static const String events = '/api/v1/dashboard/events/';

  /// `GET` — full detail for a single event (description, banner, co-owners,
  /// collaborators, `viewer_interest_status`, registration info). Confirmed
  /// live.
  static String eventDetail(String id) => '/api/v1/dashboard/events/$id/';

  /// `POST` to mark interest, `DELETE` to remove it. Confirmed live: `POST`
  /// 400s with "You need N karma to access this event." when under
  /// `min_karma`; both return the standard envelope with a human-readable
  /// `message.general` either way.
  static String eventInterest(String id) =>
      '/api/v1/dashboard/events/$id/interest/';

  /// `GET ?start_date=YYYY-MM-DD&end_date=YYYY-MM-DD` (range capped at 93
  /// days by the backend — confirmed live, rules.md §3/§9) — unified
  /// calendar feed under `response.{events,sessions}.{upcoming,ongoing,
  /// completed}`. A `month=` (month name) shortcut also exists but only
  /// covers the current year, so the app always uses the explicit range
  /// form.
  static const String calendarEvents = '/api/v1/dashboard/calendar/events/';

  // --- Learning circles — confirmed live (rules.md §3/§9); path segment is
  // `learningcircle` (singular, no space), verified against the real
  // backend rather than assumed from the reference dashboard's client. ---

  static const String circlesList = '/api/v1/dashboard/learningcircle/list/';
  static const String circlesCreate =
      '/api/v1/dashboard/learningcircle/create/';
  static const String userCircles =
      '/api/v1/dashboard/learningcircle/user-circles/';

  static String circleDetail(String id) =>
      '/api/v1/dashboard/learningcircle/info/$id/';
  static String circleEdit(String id) =>
      '/api/v1/dashboard/learningcircle/edit/$id/';
  static String circleDelete(String id) =>
      '/api/v1/dashboard/learningcircle/delete/$id/';
  static String circleMembers(String id) =>
      '/api/v1/dashboard/learningcircle/members/$id/';
  static String circleMembersAdd(String id) =>
      '/api/v1/dashboard/learningcircle/members/add/$id/';
  static String circleTransferLead(String id) =>
      '/api/v1/dashboard/learningcircle/transfer-lead/$id/';

  /// `POST` to request joining; `GET` (lead only) lists pending requests;
  /// `PATCH {"link_id", "action": "accept"|"reject"}` (lead only) responds.
  static String circleJoin(String id) =>
      '/api/v1/dashboard/learningcircle/join/$id/';

  /// `DELETE` — leave (members only; leads transfer first, creators delete).
  static String circleLeave(String id) =>
      '/api/v1/dashboard/learningcircle/leave/$id/';

  /// `DELETE {"muid"}` — the lead or creator removes a member.
  static String circleMemberRemove(String id) =>
      '/api/v1/dashboard/learningcircle/members/remove/$id/';

  static String circleInvite(String id) =>
      '/api/v1/dashboard/learningcircle/invite/$id/';
  static String circleInviteSent(String id) =>
      '/api/v1/dashboard/learningcircle/invite/sent/$id/';
  static const String circleInviteStatus =
      '/api/v1/dashboard/learningcircle/invite/status/';

  /// `POST {"is_accepted": bool}` — respond to a specific pending invite by
  /// its `link_id` (confirmed live under `invite/sent/`'s response shape;
  /// distinct from the ambiguous unfiltered `circleInviteStatus`).
  static String circleInviteRespond(String linkId) =>
      '/api/v1/dashboard/learningcircle/invite/status/$linkId/';

  static String meetingCreate(String circleId) =>
      '/api/v1/dashboard/learningcircle/meeting/create/$circleId/';
  static String meetingList(String circleId) =>
      '/api/v1/dashboard/learningcircle/meeting/list/$circleId/';
  static String meetingDetail(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/info/$id/';
  static String meetingEdit(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/edit/$id/';
  static String meetingDelete(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/delete/$id/';
  static String meetingRsvp(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/rsvp/$id/';
  static String meetingJoin(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/join/$id/';
  static String meetingLeave(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/leave/$id/';
  static String meetingAttendeeReport(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/attendee-report/$id/';
  static String meetingReport(String id) =>
      '/api/v1/dashboard/learningcircle/meeting/report/$id/';

  // --- Leaderboard — confirmed live (rules.md §3/§9) ---
  //
  // Plain, each returns its top 20 as a bare array under `response`. With
  // `pageIndex`, `perPage` or `search` (the app always sends a page), each
  // returns `{data, pagination}` over the whole board instead, every row
  // with `rank`, its 1-based place before any search
  // (`api/leaderboard/leaderboard_view.py`).

  /// `GET` — students all-time, `{muid, full_name, total_karma,
  /// institution, profile_pic}` each; `search` matches a name or μID.
  static const String studentLeaderboard = '/api/v1/leaderboard/students/';

  /// `GET` — students by karma earned this month, same shape as
  /// [studentLeaderboard].
  static const String studentLeaderboardMonthly =
      '/api/v1/leaderboard/students-monthly/';

  /// `GET` — colleges all-time, `{id, code, title, total_students,
  /// total_karma}` each; `search` matches a title or code.
  static const String collegeLeaderboard = '/api/v1/leaderboard/college/';

  /// `GET` — colleges active this month, as [collegeLeaderboard] but with
  /// `students` (active learners) for `total_students`.
  static const String collegeLeaderboardMonthly =
      '/api/v1/leaderboard/college-monthly/';
}

// --- Notifications — `api/notification/urls.py` (v2 feed), confirmed live ---

/// Notification endpoints. The feed merges personal rows and audience
/// broadcasts; read/archive accept either id space.
abstract final class NotificationPaths {
  const NotificationPaths._();

  /// `GET ?page&page_size` — the merged feed.
  static const String feed = '/api/v1/notification/';

  /// `GET` — `{unread_count}`: unread, non-archived personal rows only.
  static const String unreadCount = '/api/v1/notification/unread-count/';

  /// `PATCH {}` — mark every personal row and visible broadcast read.
  static const String readAll = '/api/v1/notification/read-all/';

  /// `PATCH {}` — mark one read; 404 "Notification not found" if not visible.
  static String read(String id) => '/api/v1/notification/$id/read/';

  /// `PATCH {}` — hide one from the feed.
  static String archive(String id) => '/api/v1/notification/$id/archive/';
}

// --- Team workspace — `api/notification/urls.py`, `api/push/urls.py` ---

/// Team (verified Admins, Fellows, Associates) announcement, push-campaign and
/// activity-log endpoints, plus the public pickers the audience form uses.
abstract final class TeamPaths {
  const TeamPaths._();

  /// `GET ?page&page_size` -> `{count, page, page_size, results}`.
  static const String broadcasts = '/api/v1/notification/broadcast/list/all/';

  /// `PATCH {title?, description?, url?, expires_at?}` -> the updated row.
  static String broadcastUpdate(String id) =>
      '/api/v1/notification/broadcast/update/id/$id/';

  /// `DELETE` one announcement.
  static String broadcastDelete(String id) =>
      '/api/v1/notification/broadcast/delete/id/$id/';

  /// `DELETE` every announcement.
  static const String broadcastDeleteAll =
      '/api/v1/notification/broadcast/delete/all/';

  /// `POST {title, description, redirect_url?, expires_in_days?}`.
  static const String sendToEveryone = '/api/v1/notification/admin/broadcast/';

  /// `GET` -> `{campaigns: [...]}`; `POST` a draft or scheduled campaign.
  static const String campaigns = '/api/v1/push/admin/campaigns/';

  /// `POST` `send` or `cancel` on one campaign.
  static String campaignAction(String id, String action) =>
      '/api/v1/push/admin/campaigns/$id/$action/';

  /// `POST {title, body, route}`: the composer's draft as a test push to
  /// the caller's own devices (`route` null when it only opens the app).
  static const String testPush = '/api/v1/push/admin/test/';

  /// `GET ?pageIndex&perPage&action` -> `{data, pagination}`.
  static const String activityLog = '/api/v1/notification/activity-log/';

  /// `GET` (public) -> `response.roles`: `[{id, title}]`.
  static const String roles = '/api/v1/register/role/list/';

  /// `GET` (public) -> `response.interestGroup`: `[{id, name, ...}]`.
  static const String interestGroups = '/api/v1/dashboard/ig/list/';

  /// `GET ?search=&perPage=20` (public) -> `response.data`: `[{id, title}]`.
  static const String colleges =
      '/api/v1/dashboard/organisation/institutes/college/';

  /// `GET ?type=muids&search&pageIndex&perPage&after` (push capability) ->
  /// `{options: [{id, label}], pagination: {hasNext, nextCursor}}`; a muid's
  /// label is "Full name (muid)".
  static const String audienceOptions = '/api/v1/push/admin/audience-options/';
}

// --- Mentor workspace — `api/dashboard/mentor/urls.py` (Plan 4) ---

/// Mentor endpoints. Sessions, participants, availability and requests are
/// `role_required([Mentor])`; writes also need an active mentor account.
abstract final class MentorPaths {
  const MentorPaths._();

  static const String _base = '/api/v1/dashboard/mentor';

  /// `GET` → `{scopes: [{scope_type, scope_id, scope_name, metrics}]}`.
  static const String overview = '$_base/overview/';
  static const String analyticsPersonal = '$_base/analytics/personal/';
  static const String profileCompletion = '$_base/profile/completion/';
  static const String personaStatus = '$_base/persona/status/';
  static const String personaCurrent = '$_base/persona/current/';

  /// `POST {persona: learner|mentor, scope_type?, scope_id?}`.
  static const String personaSwitch = '$_base/persona/switch/';

  /// `GET ?status=&sortBy=&pageIndex&perPage` — the caller's own sessions.
  static const String sessions = '$_base/session/list/';
  static String session(String id) => '$_base/session/list/$id/';
  static const String sessionCreate = '$_base/session/create/';

  /// `PATCH` edits, `DELETE` soft-deletes.
  static String sessionUpdate(String id) => '$_base/session/update/$id/';

  /// `POST` — only a SCHEDULED session.
  static String sessionComplete(String id) => '$_base/session/complete/$id/';
  static String participants(String sessionId) =>
      '$_base/session/participant/list/$sessionId/';

  /// `POST {muid}`.
  static String participantAdd(String sessionId) =>
      '$_base/session/participant/add/$sessionId/';

  /// `PATCH {attendance_status, progress_note, contributed_minutes}`.
  static String participantUpdate(String linkId) =>
      '$_base/session/participant/update/$linkId/';

  /// `GET` — REQUESTED sessions in the mentor's scopes.
  static const String studentRequests = '$_base/session/student-requests/';

  /// `PATCH {status: APPROVED|REJECTED, starts_at?, ends_at?, mode?, meeting_link?, venue?}` (POST is 405).
  static String studentRequestVerify(String sessionId) =>
      '$_base/session/student-requests/$sessionId/verify/';
  static const String availability = '$_base/availability/';
  static String availabilitySlot(String id) => '$_base/availability/$id/';

  /// `GET` → `[{id, name}]`: the interest groups the mentor can use.
  static const String igDropdown = '$_base/tasks/ig-dropdown/';
}

// --- Intern workspace — `api/dashboard/intern/urls.py` ---

/// Intern endpoints, each `role_required([Intern])`: the role must be held
/// and verified. One that names an item answers 400, not 404, when it isn't
/// there or isn't the caller's.
abstract final class InternPaths {
  const InternPaths._();

  static const String _base = '/api/v1/dashboard/intern';

  /// `GET` (`InternOverviewStatusAPI`) → `{team: {id, name, code}, status,
  /// join_date, total_intern_karma, completed_tasks, total_interns}`; 400
  /// "Not an intern." for someone in no team.
  static const String status = '$_base/overview/status/';

  /// `GET ?all&search&sortBy&pageIndex&perPage` (`InternTaskMineAPI`) →
  /// `{data, pagination}`: the caller's tasks. Without `all=true` those of
  /// earlier teams are left out. `search` looks in the title and the status.
  static const String tasks = '$_base/tasks/mine/';

  /// `PATCH {status?, output_link?, late_reason?}` (`InternTaskSubmitAPI`):
  /// moves one of the caller's tasks, hands it in or changes what was handed
  /// in. Answers with a message only; 400 for whatever isn't allowed.
  static String task(String id) => '$_base/tasks/${Uri.encodeComponent(id)}/';

  /// `GET` one of the caller's tasks (`InternTaskDetailAPI`); 400 when there
  /// is none.
  static String taskDetail(String id) => '${task(id)}detail/';

  /// `GET ?scope&search&sortBy&pageIndex&perPage` (`InternTimesheetAPI`) →
  /// `{data, pagination}`: the caller's timesheets. `scope=all` has those of
  /// earlier teams too; `search` looks in the day, "2026-12" for a month.
  /// `POST {entry_date, hours, description, task?: [{task_id, status,
  /// remark?}], blockers?, end_of_day_note?}` logs today or yesterday. It
  /// answers with a message only; 409 when the day has one already.
  static const String timesheets = '$_base/timesheets/';

  /// `GET` one of the caller's timesheets; 400 when there is none.
  /// `PATCH {hours?, description?, blockers?, end_of_day_note?, edit_reason}`
  /// changes it until the end of the second day after its own.
  static String timesheet(String id) =>
      '$timesheets${Uri.encodeComponent(id)}/';

  /// `GET` (`InternTimesheetPrefillAPI`) → `{tasks: [{task_id, title, status,
  /// deadline, output_link, …}], on_leave}`: this week's tasks; 400 with the
  /// reason for someone who can't log anything.
  static const String timesheetPrefill = '${timesheets}prefill/';

  /// `GET ?search&sortBy&pageIndex&perPage` (`InternLeaveRequestAPI`) →
  /// `{data, pagination}`: what the caller asked for. `search` looks in the
  /// type and the status.
  /// `POST {leave_type, start_date, end_date, reason}` asks for leave.
  /// Answers with a message only.
  static const String leave = '$_base/leave/';

  /// `GET` one of the caller's requests; 400 when there is none.
  /// `PATCH {action: "cancel"}` takes it back while it is pending.
  static String leaveRequest(String id) => '$leave${Uri.encodeComponent(id)}/';

  /// `GET` (`InternLeaveBalanceAPI`) → `{SICK: {used}, CASUAL: {used},
  /// EMERGENCY: {used}}`: the days approved so far.
  static const String leaveBalance = '${leave}balance/';

  /// `GET ?pageIndex&perPage` (`InternMonthlyReviewAPI`) → `{data,
  /// pagination}`: the caller's reviews, the latest month first.
  /// `POST {rating?, learnings?, challenges_faced?, next_month_plan?,
  /// monthly_review?, blockers?, suggestions?}` sends the review of the month
  /// that is open, or replaces a rejected one; 409 when there is another.
  static const String reviews = '$_base/monthly-reviews/';

  /// `GET` one of the caller's reviews; 400 when there is none. `PATCH` with
  /// the fields of the `POST` changes it while it is pending and its month is
  /// open.
  static String review(String id) => '$reviews${Uri.encodeComponent(id)}/';

  /// `GET` (`InternMonthlyReviewPrefillAPI`) → `{year, month, opens_on,
  /// closes_on, window_open, existing_review: {id, status, review_note}?,
  /// leave_days, tasks}`: the month that is open for review, or else the next
  /// one.
  static const String reviewPrefill = '${reviews}prefill/';

  /// `GET ?search&sortBy&pageIndex&perPage` (`InternTeamMembersAPI`) →
  /// `{team: {id, name, code}, data, pagination}`: who works in the caller's
  /// team, themselves too. `search` looks in the name and the μID; 400 with
  /// the reason for someone who isn't working in one.
  static const String teamMembers = '$_base/team/members/';

  /// `GET ?page&page_size` (`InternLeaderboardAPI`) → `{data, pagination}`:
  /// everyone who works in a team now, the most intern karma first. Pages are
  /// asked for in another way than those of the lists above.
  static const String leaderboard = '$_base/leaderboard/';

  /// `GET` (`InternLeaderboardMeAPI`) → `{rank, karma}`: the caller's place on
  /// the board; 400 for someone who isn't on it.
  static const String ownRank = '${leaderboard}me/';

  /// `GET ?search&sortBy&pageIndex&perPage` (`InternOverviewActivityAPI`) →
  /// `{pending_appraisal: [{task_id, task_title, pending_karma,
  /// submitted_at}], data: [{id, task_title, hashtag, source, karma,
  /// created_at}], pagination}`: what counted for the caller's karma. Each
  /// page has all the tasks that wait for an Appraiser.
  static const String karma = '$_base/overview/activity/';
}

// --- Campus workspace — `api/dashboard/campus/urls.py` (Plan 4) ---

/// Campus endpoints: `campus_staff_required` (Campus Lead, Lead Enabler,
/// Enabler). `student-list/` and the `igs|learning-circles/<id>/members/`
/// endpoints return 500 on dev and are not used.
abstract final class CampusPaths {
  const CampusPaths._();

  static const String _base = '/api/v1/dashboard/campus';

  /// `{campus, stat_cards, member_funnel, circle_health, recent_activity}`.
  static const String homeSummary = '$_base/home-summary/';

  /// `{college_name, "YYYY-MM-DD": karma, …}` for the last 7 days.
  static const String weeklyKarma = '$_base/weekly-karma/';

  /// Level, rank, lead names, 7/30-day karma, members, IG chapters.
  static const String details = '$_base/campus-details/';

  /// `GET ?search&sortBy&is_alumni&ig&pageIndex&perPage` — what the dashboard uses.
  static const String students = '$_base/student-details/';

  /// The campus's students, ranked (`?search&sortBy&is_alumni&pageIndex
  /// &perPage`; search matches name and muID). What the dashboard's Students
  /// tab reads; unlike `student-details/` it carries `user_id`.
  static String leaderboard(String orgId) => '$_base/$orgId/leaderboard/';

  /// `PATCH {is_alumni}`; the id is the student's user id.
  static String studentType(String userId) =>
      '$_base/change-student-type/$userId/';

  /// `GET` the campus's execom (current students' execom roles); `POST
  /// {muid, role_title}` gives one (Campus Lead, Lead Enabler).
  static const String execom = '$_base/execom/';

  /// `DELETE`: takes the role link id.
  static String execomMember(String id) => '$_base/execom/$id/';

  /// `GET` the assignable role titles; `POST {role_title}` adds one.
  static const String execomRoles = '$_base/execom/roles/';

  /// `GET ?q`: up to 20 current students by name or muID.
  static const String execomSearch = '$_base/execom/search/';

  /// `POST {muid}`: nominate a current student as Campus Mentor.
  static const String assignMentor = '$_base/assign-mentor/';
  static String studentActivity(String muid) =>
      '$_base/students/${Uri.encodeComponent(muid)}/activity/';
  static const String circles = '$_base/learning-circles/';

  /// `GET ?status&event_type&date_from&date_to&pageIndex&perPage`; drafts
  /// only when `status=draft`.
  static const String events = '$_base/events/';

  /// `{event_type: [{value, label}], event_scope: […]}`: every event type.
  static const String eventTypes =
      '/api/v1/dashboard/events/meta/event-type-scope/';

  /// Campus Lead (and Admin) only.
  static const String orgLinks = '/api/v1/dashboard/user/unverified-org-links/';
  static String orgLink(String id) =>
      '/api/v1/dashboard/user/unverified-org-links/$id/';
  static String eventApprove(String id) =>
      '/api/v1/dashboard/events/campus/$id/approve/';
  static String eventReject(String id) =>
      '/api/v1/dashboard/events/campus/$id/reject/';
  static const String myInvites = '/api/v1/dashboard/events/my-invites/';
  static String inviteAccept(String eventId, String id) =>
      '/api/v1/dashboard/events/manage/$eventId/collaborators/$id/accept/';
  static String inviteReject(String eventId, String id) =>
      '/api/v1/dashboard/events/manage/$eventId/collaborators/$id/reject/';
}

/// Enabler endpoints (`api/dashboard/enabler/urls.py`): Enabler / Lead Enabler.
abstract final class EnablerPaths {
  const EnablerPaths._();

  static const String _base = '/api/v1/dashboard/enabler';
  static const String homeSummary = '$_base/home-summary/';
  static const String campuses = '$_base/campuses/';
  static String campusReview(String id) => '$_base/campuses/$id/review/';
  static String campusNotes(String id) => '$_base/campuses/$id/notes/';
}

/// Per-request option flags read by the interceptors.
abstract final class RequestFlags {
  const RequestFlags._();

  /// Set on a request's `headers` to skip the auth interceptor's token attach
  /// (used by the refresh call to avoid recursion).
  static const String skipAuth = 'x-skip-auth';

  /// Set on a request's `extra` once it has been retried after a token refresh,
  /// so a second 401 doesn't loop.
  static const String retried = 'x-retried';

  /// Set on a request's `extra` to keep its 401/403 out of the refresh and
  /// retry: the request belongs to a session that has already ended, so it
  /// must never refresh, clear or retry with whoever is signed in now.
  static const String noRefresh = 'x-no-refresh';
}

/// The mobile app's own settings (backend `api/app/`).
abstract final class AppPaths {
  const AppPaths._();

  /// `GET` (public) each platform's `min_version`, `latest_version` and
  /// `store_url`, set by admins on the dashboard (System → Features).
  static const String version = '/api/v1/app/version/';
}

/// Push notifications (backend `/api/v1/push/`, docs/push-notifications.md in
/// mulearnbackend).
abstract final class PushPaths {
  const PushPaths._();

  static const String _base = '/api/v1/push';

  /// `POST {token, platform, app_version, timezone}` register or refresh;
  /// `DELETE {token}` unregister (sign-out).
  static const String devices = '$_base/devices/';

  /// `POST {dedupe_key}` a push was opened.
  static const String opened = '$_base/opened/';

  /// `GET` / `PATCH` the user's push settings.
  static const String preferences = '$_base/preferences/';

  // The Admin push endpoints live with the features that call them: the
  // engine settings in push_admin (PushAdminPaths), campaigns, stats and the
  // test push in team (TeamPaths, OutreachPaths).
}
