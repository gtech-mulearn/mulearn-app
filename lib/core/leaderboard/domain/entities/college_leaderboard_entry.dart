import 'package:freezed_annotation/freezed_annotation.dart';

part 'college_leaderboard_entry.freezed.dart';

/// A single row in the college leaderboard — pure-Dart domain entity
/// (rules.md §2). Confirmed against a real `GET /api/v1/leaderboard/college/`
/// response. `code` and `title` are nullable — the `-monthly/` variant of
/// this endpoint returns `null` for them on some rows (confirmed live),
/// unlike the all-time endpoint this DTO was originally checked against.
@freezed
abstract class CollegeLeaderboardEntry with _$CollegeLeaderboardEntry {
  const factory CollegeLeaderboardEntry({
    required int totalStudents,
    required num totalKarma,
    String? code,
    String? title,

    /// The college's organisation id, which opens its public page. Both
    /// boards return it; an older cached payload may not.
    String? id,

    /// The college's 1-based place on the whole board, searched or not.
    int? rank,
  }) = _CollegeLeaderboardEntry;
}
