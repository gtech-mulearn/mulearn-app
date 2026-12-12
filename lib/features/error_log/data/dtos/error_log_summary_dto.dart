import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/error_log/domain/entities/error_log_summary.dart';

part 'error_log_summary_dto.freezed.dart';
part 'error_log_summary_dto.g.dart';

/// `dashboard/error-log/graph/` (`ErrorGraphAPI`). Only `affected_users`
/// is read:
/// - `affected_users` is a number, the percentage of all members whose
///   muid appears in the log (the API schema calls it a list of ids).
/// - `incident_info.last_incident` is the file's first entry, the oldest,
///   not the latest (its pattern only matches at the start of the file),
///   so the app takes the latest error from the list instead.
/// - `heatmap` (errors per route) repeats what the list's rows show.
@freezed
abstract class ErrorLogSummaryDto with _$ErrorLogSummaryDto {
  const factory ErrorLogSummaryDto({@Default(0) num affectedUsers}) =
      _ErrorLogSummaryDto;

  const ErrorLogSummaryDto._();

  factory ErrorLogSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorLogSummaryDtoFromJson(json);

  ErrorLogSummary toDomain() =>
      ErrorLogSummary(affectedPercent: affectedUsers.toDouble());
}
