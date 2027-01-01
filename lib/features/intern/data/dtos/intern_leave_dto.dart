import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';

part 'intern_leave_dto.freezed.dart';
part 'intern_leave_dto.g.dart';

/// A request for leave as the intern gets it (`InternLeaveHistorySerializer`,
/// `leave/serializers.py`).
@freezed
abstract class InternLeaveDto with _$InternLeaveDto {
  const factory InternLeaveDto({
    required String id,
    String? leaveType,
    @JsonKey(fromJson: tryParseDay) DateTime? startDate,
    @JsonKey(fromJson: tryParseDay) DateTime? endDate,
    @JsonKey(fromJson: textOrNull) String? reason,
    String? status,
    @JsonKey(fromJson: textOrNull) String? reviewNote,
    @JsonKey(fromJson: personName) String? reviewedBy,
    @JsonKey(fromJson: instantOrNull) DateTime? reviewedAt,
    InternTeamDto? team,
    @JsonKey(fromJson: instantOrNull) DateTime? createdAt,
  }) = _InternLeaveDto;

  const InternLeaveDto._();

  factory InternLeaveDto.fromJson(Map<String, dynamic> json) =>
      _$InternLeaveDtoFromJson(json);

  /// Throws a [FormatException] without its days: they are what it is about.
  InternLeave toDomain() => InternLeave(
    id: id,
    firstDay: startDate ?? (throw FormatException('Leave $id has no start')),
    lastDay: endDate ?? (throw FormatException('Leave $id has no end')),
    reason: reason ?? '',
    type: LeaveType.fromWire(leaveType),
    status: LeaveStatus.fromWire(status),
    reviewNote: reviewNote,
    reviewedByName: reviewedBy,
    reviewedAt: reviewedAt,
    team: team?.toDomain(),
    createdAt: createdAt,
  );
}
