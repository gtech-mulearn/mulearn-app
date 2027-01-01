import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';

part 'ranked_intern.freezed.dart';

/// Someone on the board of all interns.
@freezed
abstract class RankedIntern with _$RankedIntern {
  const factory RankedIntern({
    /// Their place, from 1. No two people share one.
    required int rank,
    required String muid,
    required String name,

    /// What they earned as an intern, in earlier teams too.
    required int karma,
    String? photoUrl,

    /// The team they work in.
    InternTeam? team,
  }) = _RankedIntern;
}
