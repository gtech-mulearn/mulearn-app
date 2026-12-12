import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_interest_group.freezed.dart';

/// Where an Interest Group stands (`InterestGroup.status` on the backend).
enum IgStatus {
  /// Listed, and members can join.
  active,

  /// Off the public list and closed to new members; members stay.
  inactive,

  /// Asked for by a company; decided in Approvals.
  requested,

  /// A request that was cancelled.
  cancelled,

  /// The request was turned down.
  rejected;

  /// The backend's value. The field is a fixed choice, so an unknown value
  /// only appears if the backend adds one; it reads as [inactive].
  static IgStatus parse(String? raw) => switch (raw?.trim().toLowerCase()) {
    'active' => active,
    'requested' => requested,
    'cancelled' => cancelled,
    'rejected' => rejected,
    _ => inactive,
  };

  /// Whether this tool activates or deactivates it. A request is decided in
  /// Approvals: activating it here would skip that review.
  bool get canToggle => this == active || this == inactive;
}

/// The categories the dashboard offers. The backend's column is free text
/// (default `others`), so anything else reads as `others`.
const igCategories = ['coder', 'maker', 'creative', 'manager', 'others'];

/// An Interest Group as the Admin tool shows it (`InterestGroupSerializer`).
@freezed
abstract class AdminInterestGroup with _$AdminInterestGroup {
  const factory AdminInterestGroup({
    required String id,
    required String name,

    /// Short code ("WEB"); its lead roles are named after it.
    required String code,

    /// One of [igCategories].
    required String category,
    required IgStatus status,

    /// Everyone linked to it, members and mentors alike (the backend's
    /// count). Null when the backend didn't send one.
    int? members,
    String? about,

    /// A link to learning resources (the dashboard's "Resource URL").
    String? resource,
    String? officeHours,

    /// Names (or muIDs) of its leads.
    @Default(<String>[]) List<String> leads,

    /// Names of its active mentors.
    @Default(<String>[]) List<String> mentors,
    String? createdBy,
    DateTime? createdAt,
    String? updatedBy,
    DateTime? updatedAt,
  }) = _AdminInterestGroup;
}

/// One page of Interest Groups, with the total the backend reports.
typedef AdminIgPage = ({
  List<AdminInterestGroup> items,
  bool hasNext,
  int count,
});
