import 'package:mulearn_app/features/campus/domain/entities/approvals.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_event.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_groups.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_student.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_summary.dart';
import 'package:mulearn_app/features/campus/domain/entities/execom.dart';
import 'package:mulearn_app/features/campus/domain/entities/student_activity.dart';

/// A page of campus students.
typedef StudentPage = ({List<CampusStudent> items, bool hasNext, int count});

/// The campus workspace (`api/dashboard/campus/`). Throws `ApiException`.
abstract interface class CampusRepository {
  Future<CampusSummary> getSummary();

  /// `campus-details/`: level, rank, lead names and karma windows.
  Future<CampusDetails> getDetails();

  /// The last 7 days, oldest first.
  Future<List<KarmaDay>> getWeeklyKarma();

  /// `student-details/`; [sortBy] is the backend's key, `-` for descending.
  Future<StudentPage> getStudents({
    required int pageIndex,
    String search = '',
    String sortBy = '-karma',
    bool? alumni,
    int perPage = 20,
  });

  /// The campus's students from its leaderboard (what the dashboard's
  /// Students tab reads); [search] matches name and muID.
  Future<StudentPage> getLeaderboard({
    required String orgId,
    required int pageIndex,
    String search = '',
    String sortBy = '-karma',
    bool? alumni,
    int perPage = 20,
  });

  /// Marks a student as alumni or as a current student (Campus Lead, Lead
  /// Enabler); returns the backend's message.
  Future<String> setAlumni(String userId, {required bool alumni});

  /// Nominates a current student as Campus Mentor; an admin approves it.
  Future<String> nominateMentor(String muid);

  /// The campus's execom: every execom role its current students hold.
  Future<List<ExecomMember>> getExecom();

  /// The role titles an execom member can be given, A to Z.
  Future<List<String>> getExecomRoles();

  /// Up to 20 current students matching [query] by name or muID.
  Future<List<ExecomCandidate>> searchExecom(String query);

  /// Adds a role to the shared role directory; returns the backend's
  /// message ("Role created successfully" or "Role already exists").
  Future<String> createExecomRole(String title);

  /// Gives [muid] the execom role [roleTitle]; returns the backend's message.
  Future<String> addExecom(String muid, String roleTitle);

  /// Takes an execom role away; [id] is the role link.
  Future<String> removeExecom(String id);

  /// The campus's circles, most members first.
  Future<({List<CampusCircle> items, bool hasNext})> getCircles({
    required int pageIndex,
    String search = '',
  });

  /// Unverified college links at the campus (Campus Lead only), oldest
  /// request first. [search] matches name, MUID, email, mobile and college.
  Future<OrgLinkPage> getOrgLinks({
    required int pageIndex,
    String search = '',
    int perPage = 20,
  });

  /// Verifies a link; returns the backend's message.
  Future<String> verifyOrgLink(String id);

  /// The backend's event types, in its order.
  Future<List<EventTypeOption>> getEventTypes();

  /// The campus's events for [filter], latest start first.
  Future<CampusEventPage> getEvents({
    required int pageIndex,
    required CampusEventFilter filter,
  });

  /// Campus events waiting for the campus's approval.
  Future<List<PendingCampusEvent>> getPendingEvents();

  Future<String> approveEvent(String id);

  /// A reason is required by the backend.
  Future<String> rejectEvent(String id, String reason);

  /// Pending collaboration invites for entities the caller leads.
  Future<List<CollabInvite>> getInvites();

  Future<String> acceptInvite(String eventId, String id);

  Future<String> rejectInvite(String eventId, String id, String reason);

  /// A student's karma entries, newest first.
  Future<({List<StudentActivity> items, bool hasNext})> getStudentActivity(
    String muid, {
    required int pageIndex,
  });
}
