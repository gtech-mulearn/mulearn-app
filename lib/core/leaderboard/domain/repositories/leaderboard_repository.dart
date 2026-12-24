import 'package:mulearn_app/core/leaderboard/domain/entities/college_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/student_leaderboard_entry.dart';

/// One page of a board: its rows, in rank order, and whether another page
/// follows.
typedef LeaderboardPage<T> = ({List<T> items, bool hasNext});

/// Leaderboard repository contract (rules.md §2/§5). Throws [ApiException]
/// on failure.
///
/// Boards are read a page at a time over the whole board. A [search] keeps
/// only the matching rows, each still with its rank on the whole board; a
/// [fresh] read skips the copy kept on the device.
abstract interface class LeaderboardRepository {
  /// `GET /api/v1/leaderboard/students/` (all-time) or
  /// `/students-monthly/` (this month); [search] matches a name or μID.
  Future<LeaderboardPage<StudentLeaderboardEntry>> getStudentLeaderboard({
    required bool monthly,
    String search = '',
    int pageIndex = 1,
    bool fresh = false,
  });

  /// `GET /api/v1/leaderboard/college/` (all-time) or
  /// `/college-monthly/` (this month); [search] matches a title or code.
  Future<LeaderboardPage<CollegeLeaderboardEntry>> getCollegeLeaderboard({
    required bool monthly,
    String search = '',
    int pageIndex = 1,
    bool fresh = false,
  });
}
