/// How the explore feed is ordered (`sort_fields` in `ProjectsAPIView`).
enum ProjectSort {
  /// Newest first: the server's default.
  recent('Recent', '-created_at'),

  /// Oldest first.
  oldest('Oldest', 'created_at'),

  /// Most upvotes first, newest first among equals (backend c3baddfa,
  /// 2026-12-14). The dashboard's label.
  mostVoted('Most voted', '-upvotes');

  const ProjectSort(this.label, this.sortBy);

  /// The chip's label.
  final String label;

  /// The list's `sortBy` value.
  final String sortBy;
}
