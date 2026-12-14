import 'package:mulearn_app/features/interest_groups/domain/entities/ig_related.dart';
import 'package:mulearn_app/features/interest_groups/domain/entities/interest_group_summary.dart';

/// Contract for browsing the interest-group catalog and managing the
/// current user's own membership (rules.md §2 — presentation depends on
/// this abstraction, never the Dio datasource directly).
abstract interface class InterestGroupsRepository {
  /// Joins [id] (`POST ig/<id>/join/`); the backend caps how many a learner has.
  Future<void> join(String id);

  /// Leaves [id] (`DELETE ig/<id>/leave/`).
  Future<void> leave(String id);

  Future<IgPreview<IgCircleRef>> getCirclesInGroup(String igId);

  Future<IgPreview<IgEventRef>> getEventsInGroup(String igId);

  /// [fresh] skips the cached copy (after a join or leave changed a count).
  Future<List<InterestGroupSummary>> getCatalog({bool fresh = false});

  Future<InterestGroupSummary> getDetail(String id);
}
