import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';

/// The board of all interns, by the karma they earned as interns. Throws an
/// `ApiException` on failure.
abstract interface class InternLeaderboardRepository {
  /// Everyone who works in a team now, the most karma first.
  Future<InternPage<RankedIntern>> board({required int pageIndex});

  /// Where the signed-in intern is on it. Null for someone who isn't on it:
  /// their internship hasn't started, or is over.
  Future<InternRank?> ownRank();
}
