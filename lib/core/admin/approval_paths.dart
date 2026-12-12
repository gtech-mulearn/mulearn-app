import 'package:mulearn_app/core/session/role_titles.dart';

/// Where the Admin workspace's Approvals inbox reads its requests
/// (docs/admin-workspace.md, "Approvals: the queues"). In core because the
/// count the Admin home and Home's Admin card show ([ApprovalList] counts,
/// `approvals_count.dart`) reads the same lists the inbox pages through.
/// Every list is paged the `pageIndex`/`perPage` way, with the total under
/// `pagination.count`.
abstract final class ApprovalPaths {
  const ApprovalPaths._();

  /// Unverified role links, newest first (`UserVerificationAPI`), one role
  /// at a time with `?role=<title>`; rows under `data`.
  static const String roleRequests = '/api/v1/dashboard/user/verification/';

  /// Mentor applications (`MentorListAPI`); `?status=PENDING` leaves out
  /// the affiliation changes listed by [mentorChangeRequests].
  static const String mentorApplications = '/api/v1/dashboard/mentor/list/';

  /// Pending applications from mentors already approved for the same tier:
  /// a change of affiliation (`MentorChangeRequestListAPI`).
  static const String mentorChangeRequests =
      '/api/v1/dashboard/mentor/change-requests/';

  /// Tasks from mentors and companies waiting for review, oldest first
  /// (`AdminTaskApprovalAPI`); rows under `tasks`, not `data`.
  static const String pendingTasks = '/api/v1/dashboard/task/pending/';

  /// Organisations members added that no Admin has decided on yet
  /// (`UnverifiedOrganizationsListAPI`).
  static const String organisationRequests =
      '/api/v1/dashboard/organisation/verify/list/';

  /// Interest group requests from companies (`InterestGroupRequestAPI`);
  /// `?status=requested` for the undecided ones.
  static const String igRequests = '/api/v1/dashboard/ig/request/';
}

/// The inbox's filter chips, in the order they show.
enum ApprovalQueue {
  roles,
  mentors,
  tasks,
  organisations,
  igRequests;

  /// The lists this queue is made of, in the order they show.
  List<ApprovalList> get lists => [
    for (final list in ApprovalList.values)
      if (list.queue == this) list,
  ];
}

/// One list of pending requests. Most queues are one list; Roles is one per
/// role (the backend filters by a single title), and Mentors is affiliation
/// changes, then new applications.
enum ApprovalList {
  campusLeads(
    ApprovalQueue.roles,
    ApprovalPaths.roleRequests,
    role: RoleTitles.campusLead,
  ),
  leadEnablers(
    ApprovalQueue.roles,
    ApprovalPaths.roleRequests,
    role: RoleTitles.leadEnabler,
  ),
  zonalCampusLeads(
    ApprovalQueue.roles,
    ApprovalPaths.roleRequests,
    role: RoleTitles.zonalCampusLead,
  ),
  districtCampusLeads(
    ApprovalQueue.roles,
    ApprovalPaths.roleRequests,
    role: RoleTitles.districtCampusLead,
  ),
  enablers(
    ApprovalQueue.roles,
    ApprovalPaths.roleRequests,
    role: RoleTitles.enabler,
  ),
  mentorChanges(ApprovalQueue.mentors, ApprovalPaths.mentorChangeRequests),
  mentorApplications(
    ApprovalQueue.mentors,
    ApprovalPaths.mentorApplications,
    status: 'PENDING',
  ),
  tasks(ApprovalQueue.tasks, ApprovalPaths.pendingTasks, rowsKey: 'tasks'),
  organisations(
    ApprovalQueue.organisations,
    ApprovalPaths.organisationRequests,
  ),
  igRequests(
    ApprovalQueue.igRequests,
    ApprovalPaths.igRequests,
    status: 'requested',
  );

  const ApprovalList(
    this.queue,
    this.path, {
    this.role,
    this.status,
    this.rowsKey = 'data',
  });

  final ApprovalQueue queue;
  final String path;

  /// The role title a Roles list asks for (`?role=`).
  final String? role;

  /// The status that marks a request as undecided (`?status=`), where the
  /// endpoint lists decided ones too.
  final String? status;

  /// Where the rows are in the envelope's `response`.
  final String rowsKey;

  /// The query that picks out this list's pending requests.
  Map<String, String> get filter => {'role': ?role, 'status': ?status};
}
