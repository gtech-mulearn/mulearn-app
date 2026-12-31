import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/pending_karma.dart';

part 'pending_karma_dto.freezed.dart';
part 'pending_karma_dto.g.dart';

/// One of the `pending_appraisal` of `GET intern/overview/activity/`.
@freezed
abstract class PendingKarmaDto with _$PendingKarmaDto {
  const factory PendingKarmaDto({
    required String taskId,
    required String taskTitle,
    @JsonKey(fromJson: intOrNull) int? pendingKarma,
    @JsonKey(fromJson: instantOrNull) DateTime? submittedAt,
  }) = _PendingKarmaDto;

  const PendingKarmaDto._();

  factory PendingKarmaDto.fromJson(Map<String, dynamic> json) =>
      _$PendingKarmaDtoFromJson(json);

  PendingKarma toDomain() => PendingKarma(
    taskId: taskId,
    title: taskTitle,
    karma: pendingKarma,
    submittedAt: submittedAt,
  );
}
