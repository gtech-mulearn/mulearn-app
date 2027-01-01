import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';

part 'intern_overview.freezed.dart';

/// Where an intern stands: their team, status and totals.
@freezed
abstract class InternOverview with _$InternOverview {
  const factory InternOverview({
    /// Karma earned as an intern, in every team they were in.
    required int karma,
    required int completedTasks,
    InternTeam? team,

    /// Null for a status the app doesn't know.
    InternStatus? status,

    /// The day they were first added to a team. The internship itself can
    /// start later; the backend doesn't send that day.
    DateTime? addedOn,
  }) = _InternOverview;
}
