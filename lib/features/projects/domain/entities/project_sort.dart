/// How the explore feed is ordered. The server sorts projects only by when
/// they were made (`sort_fields={"created_at": ...}` in `ProjectsAPIView`),
/// so there is no "most upvoted" order to offer.
enum ProjectSort {
  /// Newest first: the server's default.
  recent('Recent', '-created_at'),

  /// Oldest first.
  oldest('Oldest', 'created_at');

  const ProjectSort(this.label, this.sortBy);

  /// The chip's label.
  final String label;

  /// The list's `sortBy` value.
  final String sortBy;
}
