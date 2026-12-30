import 'package:mulearn_app/features/mentor/domain/entities/mentor_scope.dart';

/// What a mentor can do with the scopes `mentor/overview/` lists for them.
/// It decides which rows the hub shows; the backend checks every request
/// again, against the same links and grants.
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
  /// groups, IG Mentors for global events of theirs. Company events are
  /// approved by the company's owner.
  bool get canReviewEvents =>
      _has(MentorScopeType.igMentor) || _has(MentorScopeType.campusMentor);

  /// Create an event as an interest group, a campus's group or a company.
  bool get canCreateEvents => canReviewEvents || companyScope != null;

  /// The company they mentor for, if any.
  MentorScope? get companyScope =>
      scopes.where((s) => s.type == MentorScopeType.companyMentor).firstOrNull;
}
