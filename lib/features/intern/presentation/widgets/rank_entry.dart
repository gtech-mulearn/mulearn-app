import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';

/// [intern] as a place on a podium or a row of a board.
MuRankEntry rankEntryOf(RankedIntern intern) => MuRankEntry(
  name: intern.name,
  karma: intern.karma,
  subtitle: intern.team?.name,
  photoUrl: intern.photoUrl,
);
