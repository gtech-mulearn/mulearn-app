/// A Zonal or District Campus Lead's region (the dashboard's /zonal and
/// /district pages). Both use the same endpoints under their own base, and
/// the backend works the region out from the lead's own college link.
enum RegionKind {
  zone(
    path: '/zone',
    base: '/api/v1/dashboard/zonal',
    details: 'zonal-details/',
    top: 'top-districts/',
    noun: 'zone',
    title: 'Zone',
    leadTitle: 'Zonal Campus Lead',
    topTitle: 'Top districts',
  ),
  district(
    path: '/district',
    base: '/api/v1/dashboard/district',
    details: 'district-details/',
    top: 'top-campus/',
    noun: 'district',
    title: 'District',
    leadTitle: 'District Campus Lead',
    topTitle: 'Top campuses',
  );

  const RegionKind({
    required this.path,
    required this.base,
    required this.details,
    required this.top,
    required this.noun,
    required this.title,
    required this.leadTitle,
    required this.topTitle,
  });

  /// The app route (`RoutePaths.zone` / `RoutePaths.district`).
  final String path;
  final String base;
  final String details;
  final String top;

  /// "zone" / "district", for sentences.
  final String noun;

  /// "Zone" / "District", for titles.
  final String title;

  /// The lead's role title, as the backend names it.
  final String leadTitle;
  final String topTitle;
}

/// `zonal-details/` / `district-details/`. [zone] is set for a district.
/// [rank] is the region's place among all zones (or districts) by karma;
/// [activeMembers] earned karma since the 1st of this month.
typedef RegionDetails = ({
  String name,
  String? zone,
  int? rank,
  String? lead,
  int karma,
  int totalMembers,
  int activeMembers,
});

/// One of the region's top three districts (zone) or campuses (district).
typedef RegionTop = ({String name, int rank, int karma});

/// How many of the region's students are at one level.
typedef RegionLevel = ({int level, int students});

/// One of the region's students.
typedef RegionStudent = ({
  String fullName,
  String muid,
  int karma,
  int? rank,
  String level,
});

/// One of the region's colleges. [lead] is its Campus Lead's name; the
/// backend sends no phone number.
typedef RegionCollege = ({
  String id,
  String title,
  String code,
  String? level,
  String? lead,
});

typedef RegionPage<T> = ({List<T> items, bool hasNext, int count});

/// The students list's order; [query] is the backend's `sortBy`.
enum RegionStudentSort {
  karma('Karma', '-karma'),
  level('Level', '-level'),
  name('Name', 'full_name');

  const RegionStudentSort(this.label, this.query);
  final String label;
  final String query;
}

/// The colleges list's order (the backend sorts by title or code only).
enum RegionCollegeSort {
  name('Name', 'title'),
  code('Code', 'code');

  const RegionCollegeSort(this.label, this.query);
  final String label;
  final String query;
}

/// The backend's message when the lead has no college link, so it cannot
/// tell which region is theirs.
const noCollegeMessage = 'No college organization linked to this user.';
