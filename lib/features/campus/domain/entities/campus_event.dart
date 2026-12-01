import 'package:freezed_annotation/freezed_annotation.dart';

part 'campus_event.freezed.dart';

/// One event of the campus (`campus/events/`, `CampusEventListSerializer`):
/// the campus's own and its campus IG chapters'.
@freezed
abstract class CampusEvent with _$CampusEvent {
  const factory CampusEvent({
    required String id,
    required String title,
    required String status,
    required int interestCount,
    required List<String> tags,
    DateTime? start,
    DateTime? end,
    String? venueType,
    String? venueCity,
  }) = _CampusEvent;
}

/// The statuses the dashboard's Events tab filters by, plus the one the
/// campus approves. `null` is the backend's default: everything but drafts.
enum CampusEventStatus {
  all(null, 'All'),
  pendingApproval('pending_campus_approval', 'Pending approval'),
  published('published', 'Published'),
  ongoing('ongoing', 'Ongoing'),
  completed('completed', 'Completed'),
  cancelled('cancelled', 'Cancelled'),
  draft('draft', 'Draft');

  const CampusEventStatus(this.query, this.label);

  /// The backend's `status` value.
  final String? query;
  final String label;

  /// How a row names an event's [status]; unknown values read as-is.
  static String labelFor(String status) =>
      values.where((s) => s.query == status).firstOrNull?.label ??
      switch (status) {
        'pending_approval' => 'Pending review',
        'pending_mentor_approval' => 'Pending mentor',
        'rejected' => 'Rejected',
        _ => status,
      };
}

/// What the campus events list is filtered by. [day] keeps events starting
/// on that day (the dashboard sets date_from and date_to to it); [type] is
/// one of the backend's event types (`hackathon`, `workshop`, …).
typedef CampusEventFilter = ({
  CampusEventStatus status,
  DateTime? day,
  String? type,
});

/// One of the backend's event types (`events/meta/event-type-scope/`).
typedef EventTypeOption = ({String value, String label});

/// One page of campus events, with the total the backend reports.
typedef CampusEventPage = ({List<CampusEvent> items, bool hasNext, int count});
