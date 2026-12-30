import 'package:mulearn_app/features/mentor/domain/entities/mentor_scope.dart';

/// What a mentor can do, from the scopes `mentor/overview/` lists: one per
/// active interest-group link and one per approved campus or company
/// application. The hub offers its rows by it, and keeps the tasks row for a
/// mentor who already has some. The backend checks every request again, for
/// events and sessions against scope grants, so in rare cases it refuses what
/// a row offers.
class MentorAbilities {
  /// The abilities of a mentor holding [scopes].
  const MentorAbilities(this.scopes);

  final List<MentorScope> scopes;

  bool _has(MentorScopeType type) => scopes.any((s) => s.type == type);

  /// Propose a task for an interest group they mentor. The overview lists
  /// one IG scope per active mentor link, whatever the tier, and those links
  /// are what `tasks/ig-dropdown/` and the create endpoint check.
  bool get canRequestTasks => _has(MentorScopeType.igMentor);

  /// Approve or reject an event before it goes on to the campus or an Admin
  /// (`MentorEventApproveAPI`): Campus Mentors for their campus's interest
  /// groups, IG Mentors for global events of theirs. Company events never
  /// come to a mentor.
  bool get canReviewEvents =>
      _has(MentorScopeType.igMentor) || _has(MentorScopeType.campusMentor);

  /// Create an event as an interest group, a campus's group or a company.
  bool get canCreateEvents =>
      canReviewEvents || _has(MentorScopeType.companyMentor);
}
