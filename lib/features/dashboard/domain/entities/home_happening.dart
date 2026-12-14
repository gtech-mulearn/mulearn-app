import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_happening.freezed.dart';

/// What a Home happening opens.
enum HomeHappeningKind {
  /// An event (`events/<id>`).
  event,

  /// An Office Hours episode of Weekly Twitches.
  officeHours,
}

/// An upcoming event as the events list returns it, with what Home ranks it
/// by: who organises it, for whom, and its cluster.
@freezed
abstract class UpcomingEvent with _$UpcomingEvent {
  const factory UpcomingEvent({
    required String id,
    required String title,
    required DateTime startsAt,

    /// `global`, `campus`, `ig`, `campus_ig` or `company`.
    required String scope,

    /// The IG cluster it's for (`coder`, `maker`, …), lower case.
    String? cluster,
    String? organiserCampusId,
    String? organiserIgId,
    String? organiserIgName,

    /// "Online", or the city.
    String? place,
  }) = _UpcomingEvent;
}

/// An upcoming Office Hours episode and the groups it's tagged with.
@freezed
abstract class UpcomingEpisode with _$UpcomingEpisode {
  const factory UpcomingEpisode({
    required String id,
    required String title,
    required DateTime startsAt,
    @Default(<String>[]) List<String> interestGroups,

    /// False when only the day was announced: [startsAt] is then midnight
    /// and no time should be shown.
    @Default(true) bool hasTime,
  }) = _UpcomingEpisode;
}

/// One row on Home: an event or an episode, and why it's there.
@freezed
abstract class HomeHappening with _$HomeHappening {
  const factory HomeHappening({
    required String id,
    required HomeHappeningKind kind,
    required String title,
    required DateTime startsAt,

    /// False when only the day is known (see [UpcomingEpisode.hasTime]).
    @Default(true) bool hasTime,
    String? place,

    /// The group or cluster it was picked for, e.g. "Web Development".
    String? because,
  }) = _HomeHappening;
}
