/// Centralized route paths (rules.md §5) — never hardcode a route string inline
/// in a widget.
abstract final class RoutePaths {
  const RoutePaths._();

  static const String splash = '/splash';
  static const String signIn = '/sign-in';

  /// First-launch arrival beats (signed out, once per device).
  static const String welcome = '/welcome';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String registerBasicInfo = '/register';
  static const String registerRoleSelection = '/register/role';
  static const String registerDetails = '/register/details';
  static const String onboardingInterests = '/onboarding/interests';
  static const String home = '/home';
  static const String tasks = '/tasks';
  static const String taskDetail = '/tasks/:id';
  static String taskDetailPath(String id) => '/tasks/$id';
  static const String journey = '/journey';

  /// The bottom-bar tab roots, in the shell's branch order (`app_router.dart`).
  /// Open them with `context.openTab`, never `push`.
  static const List<String> tabRoots = [
    home,
    tasks,
    journey,
    leaderboard,
    profile,
  ];
  static const String leaderboard = '/leaderboard';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
  static const String settingsPassword = '/settings/password';
  static const String settingsBlocked = '/settings/blocked';

  /// Discord's OAuth redirect, opened as an App Link (same path as the
  /// dashboard's page). Query: `code`.
  static const String connectDiscord = '/dashboard/connect-discord';

  // --- Role workspaces (Plan 4), opened from Home and Profile ---
  static const String mentor = '/mentor';
  static const String campus = '/campus';
  static const String campusStudents = '/campus/students';
  static const String campusGroups = '/campus/groups';
  static const String campusApprovals = '/campus/approvals';

  /// A Zonal Campus Lead's zone, and its students and colleges.
  static const String zone = '/zone';
  static const String zoneStudents = '/zone/students';
  static const String zoneColleges = '/zone/colleges';

  /// A District Campus Lead's district, and its students and colleges.
  static const String district = '/district';
  static const String districtStudents = '/district/students';
  static const String districtColleges = '/district/colleges';

  /// The campus's execom (every campus role; editing is Lead / Lead Enabler).
  static const String campusExecom = '/campus/execom';

  /// The campus's events (every campus role).
  static const String campusEvents = '/campus/events';

  /// Every unverified college link (Campus Lead), from Approvals' "See all".
  static const String campusLinks = '/campus/approvals/links';
  static const String enablerCampuses = '/enabler/campuses';
  static const String enablerCampus = '/enabler/campuses/:id';
  static String enablerCampusPath(String id) => '/enabler/campuses/$id';
  static const String campusStudent = '/campus/students/:muid';
  static String campusStudentPath(String muid) =>
      '/campus/students/${Uri.encodeComponent(muid)}';
  // --- Admin workspace (docs/admin-workspace.md) -----------------------
  // One block per tool, each owned by its feature. Add a tool's own routes
  // inside its block only.

  /// The Admin home: every tool the user can use, grouped.
  static const String admin = '/admin';

  // Admin: Approvals (admin_approvals)
  static const String adminApprovals = '/admin/approvals';

  // Admin: Members (admin_members)
  static const String adminMembers = '/admin/members';
  static const String adminMember = '/admin/members/:userId';
  static String adminMemberPath(String userId) =>
      '/admin/members/${Uri.encodeComponent(userId)}';

  // Admin: Organisations (admin_organisations)
  static const String adminOrganisations = '/admin/organisations';
  static const String adminOrganisation = '/admin/organisations/:code';
  static String adminOrganisationPath(String code) =>
      '/admin/organisations/${Uri.encodeComponent(code)}';

  // Admin: Interest Groups (admin_interest_groups)
  static const String adminInterestGroups = '/admin/interest-groups';
  static const String adminInterestGroup = '/admin/interest-groups/:id';
  static String adminInterestGroupPath(String id) =>
      '/admin/interest-groups/${Uri.encodeComponent(id)}';

  // Admin: Tasks (admin_tasks)
  static const String adminTasks = '/admin/tasks';
  static const String adminTask = '/admin/tasks/:id';
  static String adminTaskPath(String id) =>
      '/admin/tasks/${Uri.encodeComponent(id)}';

  // Admin: Karma vouchers (admin_karma_vouchers)
  static const String adminKarmaVouchers = '/admin/karma-vouchers';

  // Admin: Achievements (admin_achievements)
  static const String adminAchievements = '/admin/achievements';

  // Admin: Announcements (team)
  static const String adminAnnouncements = '/admin/announcements';
  static const String adminAnnouncementNew = '/admin/announcements/new';
  static const String adminAnnouncement = '/admin/announcements/:id';
  static String adminAnnouncementPath(String id) =>
      '/admin/announcements/${Uri.encodeComponent(id)}';
  static const String adminAnnouncementEdit = '/admin/announcements/:id/edit';
  static String adminAnnouncementEditPath(String id) =>
      '/admin/announcements/${Uri.encodeComponent(id)}/edit';

  // Admin: Push campaigns (team)
  static const String adminPushCampaigns = '/admin/push-campaigns';
  static const String adminPushCampaignNew = '/admin/push-campaigns/new';
  static const String adminPushCampaign = '/admin/push-campaigns/:id';
  static String adminPushCampaignPath(String id) =>
      '/admin/push-campaigns/${Uri.encodeComponent(id)}';

  // Admin: Short links (short_links)
  static const String adminShortLinks = '/admin/short-links';
  static const String adminShortLink = '/admin/short-links/:id';
  static String adminShortLinkPath(String id) =>
      '/admin/short-links/${Uri.encodeComponent(id)}';

  // Admin: Sent history (team)
  static const String adminSentHistory = '/admin/sent-history';

  // Admin: Push settings (push_admin)
  static const String adminPushSettings = '/admin/push-settings';

  // Admin: Error log (error_log)
  static const String adminErrorLog = '/admin/error-log';

  // --- End of the Admin workspace --------------------------------------

  static const String mentorSessions = '/mentor/sessions';
  static const String mentorSessionNew = '/mentor/sessions/new';
  static const String mentorSessionEdit = '/mentor/sessions/:id/edit';
  static String mentorSessionEditPath(String id) => '/mentor/sessions/$id/edit';
  static const String mentorRequests = '/mentor/requests';
  static const String mentorAvailability = '/mentor/availability';
  static const String mentorSessionDetail = '/mentor/sessions/:id';
  static String mentorSessionDetailPath(String id) => '/mentor/sessions/$id';

  /// The tasks a mentor proposed.
  static const String mentorTasks = '/mentor/tasks';
  static const String mentorTaskNew = '/mentor/tasks/new';
  static const String mentorTask = '/mentor/tasks/:id';
  static const String mentorTaskEdit = '/mentor/tasks/:id/edit';
  static String mentorTaskPath(String id) => '/mentor/tasks/$id';
  static String mentorTaskEditPath(String id) => '/mentor/tasks/$id/edit';

  /// A mentor's applications, and the form (open to anyone with the Mentor
  /// role, approved or not: it's how they get approved).
  static const String mentorApplications = '/mentor/applications';
  static const String mentorApply = '/mentor/apply';
  static String mentorApplyEditPath(String id) =>
      '/mentor/apply?edit=${Uri.encodeQueryComponent(id)}';
  static String mentorApplyAgainPath(String id) =>
      '/mentor/apply?from=${Uri.encodeQueryComponent(id)}';

  /// The form with a tier already chosen (its backend value).
  static String mentorApplyTierPath(String tier) =>
      '/mentor/apply?tier=${Uri.encodeQueryComponent(tier)}';

  // --- Intern workspace (intern) ----------------------------------------

  /// The intern workspace's home.
  static const String intern = '/intern';

  /// The tasks the Lead assigned, one of them, and the form that hands it in.
  static const String internTasks = '/intern/tasks';
  static const String internTask = '/intern/tasks/:id';
  static const String internTaskSubmit = '/intern/tasks/:id/submit';
  static String internTaskPath(String id) =>
      '/intern/tasks/${Uri.encodeComponent(id)}';
  static String internTaskSubmitPath(String id) =>
      '${internTaskPath(id)}/submit';

  /// The daily timesheets, the form that logs a day, one timesheet, and the
  /// form that changes it.
  static const String internTimesheets = '/intern/timesheets';
  static const String internTimesheetLog = '/intern/timesheets/new';
  static const String internTimesheet = '/intern/timesheets/:id';
  static const String internTimesheetEdit = '/intern/timesheets/:id/edit';

  /// The form with a day already picked ("2026-12-31").
  static String internTimesheetLogPath(String day) =>
      '$internTimesheetLog?day=${Uri.encodeQueryComponent(day)}';
  static String internTimesheetPath(String id) =>
      '/intern/timesheets/${Uri.encodeComponent(id)}';
  static String internTimesheetEditPath(String id) =>
      '${internTimesheetPath(id)}/edit';

  /// The requests for leave, the form that asks for some, and one request.
  static const String internLeaves = '/intern/leave';
  static const String internLeaveNew = '/intern/leave/new';
  static const String internLeave = '/intern/leave/:id';
  static String internLeavePath(String id) =>
      '$internLeaves/${Uri.encodeComponent(id)}';

  /// The monthly reviews, the form that sends or changes one, and one review.
  static const String internReviews = '/intern/monthly-review';
  static const String internReviewWrite = '/intern/monthly-review/write';
  static const String internReview = '/intern/monthly-review/:id';
  static String internReviewPath(String id) =>
      '$internReviews/${Uri.encodeComponent(id)}';

  /// Who works in the intern's team.
  static const String internTeam = '/intern/team';

  /// The board of all interns.
  static const String internLeaderboard = '/intern/leaderboard';

  /// What the intern logged, sent and submitted.
  static const String internActivity = '/intern/activity';

  /// Where the intern's karma came from.
  static const String internKarma = '/intern/karma';

  /// Read-only view of another user's profile by muid.
  static const String publicProfile = '/u/:muid';
  static String publicProfilePath(String muid) =>
      '/u/${Uri.encodeComponent(muid)}';

  /// A college's public page (the dashboard's /dashboard/campus/:id).
  static const String publicCampus = '/campuses/:id';
  static String publicCampusPath(String id) => '/campuses/$id';

  static const String search = '/search';

  static const String interestGroups = '/interest-groups';
  static const String interestGroupDetail = '/interest-groups/:id';
  static String interestGroupDetailPath(String id) => '/interest-groups/$id';

  static const String events = '/events';

  /// Events filtered to one interest group.
  static String eventsInGroup(String igId) =>
      '/events?ig=${Uri.encodeQueryComponent(igId)}';
  static const String eventDetail = '/events/:id';
  static String eventDetailPath(String id) => '/events/$id';

  static const String calendar = '/calendar';

  /// Jobs, internships and gigs from verified companies, and your applications.
  static const String opportunities = '/opportunities';

  /// Weekly Twitches; `?show=<slug>` opens on a show.
  /// A learner's mentor sessions: join one, ask for one, rate one.
  static const String learnerSessions = '/sessions';

  static const String projects = '/projects';
  static const String projectNew = '/projects/new';
  static const String project = '/projects/:id';
  static String projectPath(String id) => '/projects/$id';
  static const String projectEdit = '/projects/:id/edit';
  static String projectEditPath(String id) => '/projects/$id/edit';

  static const String problemStatements = '/problem-statements';
  static const String problemStatement = '/problem-statements/:id';
  static String problemStatementPath(String id) => '/problem-statements/$id';

  static const String weeklyTwitches = '/weekly-twitches';
  static String weeklyTwitchesShowPath(String show) =>
      '/weekly-twitches?show=$show';
  static const String weeklyTwitch = '/weekly-twitches/:show/:id';
  static String weeklyTwitchPath(String show, String id) =>
      '/weekly-twitches/$show/$id';

  static const String learningCircles = '/circles';

  /// The circles catalogue filtered to one interest group.
  static String learningCirclesInGroup(String igId) =>
      '/circles?ig=${Uri.encodeQueryComponent(igId)}';
  static const String createLearningCircle = '/circles/create';
  static const String learningCircleDetail = '/circles/:id';
  static String learningCircleDetailPath(String id) => '/circles/$id';
  static const String createMeeting = '/circles/:id/meetings/create';
  static String createMeetingPath(String circleId) =>
      '/circles/$circleId/meetings/create';
  static const String meetingDetail = '/meetings/:id';
  static String meetingDetailPath(String id) => '/meetings/$id';
  static const String editMeeting = '/meetings/:id/edit';
  static String editMeetingPath(String id) => '/meetings/$id/edit';
}
