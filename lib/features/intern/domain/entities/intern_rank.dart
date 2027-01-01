import 'package:freezed_annotation/freezed_annotation.dart';

part 'intern_rank.freezed.dart';

/// Where the signed-in intern is on the board of all interns.
@freezed
abstract class InternRank with _$InternRank {
  const factory InternRank({
    /// Their place, from 1.
    required int rank,

    /// What they earned as an intern, in earlier teams too.
    required int karma,
  }) = _InternRank;
}
