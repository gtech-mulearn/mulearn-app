import 'package:mulearn_app/features/dashboard/domain/entities/home_happening.dart';

/// Home's two lists: what's on at the learner's campus, then what's coming
/// up for their groups.
typedef HomeHappenings = ({
  List<HomeHappening> atCampus,
  List<HomeHappening> comingUp,
});

/// Picks Home's happenings. Pure, so it can be tested without a server.
///
/// **At your campus**: events their own college organises, or scoped to a
/// campus they belong to (the list only returns those to its members),
/// soonest first.
///
/// **Coming up**: the rest, personalised. First events organised by or for
/// one of [myIgIds] and Office Hours tagged with one of [myIgNames]; then,
/// to fill up, events for one of [myClusters]. Soonest first. With nothing
/// matching (or no groups yet), the soonest of everything, so the section
/// still says what's next.
HomeHappenings pickHomeHappenings({
  required List<UpcomingEvent> events,
  required List<UpcomingEpisode> episodes,
  required String? collegeId,
  required Set<String> myIgIds,
  required Set<String> myIgNames,
  required Set<String> myClusters,
  int campusCount = 3,
  int comingUpCount = 4,
}) {
  int bySoonest(HomeHappening a, HomeHappening b) =>
      a.startsAt.compareTo(b.startsAt);

  HomeHappening ofEvent(UpcomingEvent e, {String? because}) => HomeHappening(
    id: e.id,
    kind: HomeHappeningKind.event,
    title: e.title,
    startsAt: e.startsAt,
    place: e.place,
    because: because,
  );
  HomeHappening ofEpisode(UpcomingEpisode e, {String? because}) =>
      HomeHappening(
        id: e.id,
        kind: HomeHappeningKind.officeHours,
        title: e.title,
        startsAt: e.startsAt,
        hasTime: e.hasTime,
        place: 'Office Hours',
        because: because,
      );

  bool atCampus(UpcomingEvent e) =>
      (collegeId != null && e.organiserCampusId == collegeId) ||
      e.scope == 'campus' ||
      e.scope == 'campus_ig';

  final campus = [
    for (final e in events)
      if (atCampus(e)) ofEvent(e),
  ]..sort(bySoonest);
  final shownAtCampus = campus.take(campusCount).toList();
  // Campus events past the first few stay in play for Coming up.
  final shownIds = {for (final h in shownAtCampus) h.id};
  final elsewhere = [
    for (final e in events)
      if (!shownIds.contains(e.id)) e,
  ];

  final lowerNames = {for (final n in myIgNames) n.toLowerCase()};
  String? groupOf(UpcomingEvent e) {
    if (e.organiserIgId != null && myIgIds.contains(e.organiserIgId)) {
      return e.organiserIgName;
    }
    // The list returns IG-scoped events only to that group's members.
    return e.scope == 'ig' ? (e.organiserIgName ?? 'Your group') : null;
  }

  final forGroups = <HomeHappening>[
    for (final e in elsewhere)
      if (groupOf(e) case final g?) ofEvent(e, because: g),
    for (final e in episodes)
      if (e.interestGroups.firstWhereOrNull(
            (g) => lowerNames.contains(g.toLowerCase()),
          )
          case final g?)
        ofEpisode(e, because: g),
  ]..sort(bySoonest);
  final picked = {for (final h in forGroups) h.id};
  final forClusters = <HomeHappening>[
    for (final e in elsewhere)
      if (!picked.contains(e.id) &&
          e.cluster != null &&
          myClusters.contains(e.cluster))
        ofEvent(e, because: _clusterLabel(e.cluster!)),
  ]..sort(bySoonest);

  var comingUp = [...forGroups, ...forClusters].take(comingUpCount).toList();
  if (comingUp.isEmpty) {
    comingUp = ([
      for (final e in elsewhere) ofEvent(e),
      for (final e in episodes) ofEpisode(e),
    ]..sort(bySoonest)).take(comingUpCount).toList();
  }
  return (atCampus: shownAtCampus, comingUp: comingUp..sort(bySoonest));
}

/// "coder" → "Coder".
String _clusterLabel(String cluster) =>
    cluster.isEmpty ? cluster : cluster[0].toUpperCase() + cluster.substring(1);

extension<T> on List<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    for (final e in this) {
      if (test(e)) return e;
    }
    return null;
  }
}
