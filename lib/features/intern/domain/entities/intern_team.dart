import 'package:freezed_annotation/freezed_annotation.dart';

part 'intern_team.freezed.dart';

/// An intern team.
@freezed
abstract class InternTeam with _$InternTeam {
  const factory InternTeam({
    required String id,
    required String name,

    /// Its short name, "PIX".
    required String code,
  }) = _InternTeam;
}
