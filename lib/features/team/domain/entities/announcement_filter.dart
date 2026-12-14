import 'package:mulearn_app/features/team/domain/entities/announcement.dart';

/// Whether an announcement still shows to people: live (its expiry is still
/// ahead) or expired.
enum AnnouncementState { live, expired }

/// What the announcements list asks the backend for: words in the title or
/// message, live or expired, and where it came from. Empty asks for every
/// announcement.
typedef AnnouncementFilter = ({
  String search,
  AnnouncementState? state,
  AnnouncementSource? source,
});

/// Every announcement.
const AnnouncementFilter noAnnouncementFilter = (
  search: '',
  state: null,
  source: null,
);

extension AnnouncementFilterX on AnnouncementFilter {
  /// Nothing narrows the list.
  bool get isEmpty => search.isEmpty && state == null && source == null;
}
