import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_entry.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_source.dart';

part 'karma_entry_dto.freezed.dart';
part 'karma_entry_dto.g.dart';

/// A row of `GET intern/overview/activity/` (`InternOverviewActivityAPI`).
/// [taskTitle] also has the backend's words for what isn't a task.
@freezed
abstract class KarmaEntryDto with _$KarmaEntryDto {
  const factory KarmaEntryDto({
    required String id,
    required String taskTitle,
    @JsonKey(fromJson: textOrNull) String? hashtag,
    @JsonKey(fromJson: textOrNull) String? source,
    @JsonKey(fromJson: intOrNull) int? karma,
    @JsonKey(fromJson: instantOrNull) DateTime? createdAt,
  }) = _KarmaEntryDto;

  const KarmaEntryDto._();

  factory KarmaEntryDto.fromJson(Map<String, dynamic> json) =>
      _$KarmaEntryDtoFromJson(json);

  KarmaEntry toDomain() => KarmaEntry(
    id: id,
    title: taskTitle,
    karma: karma ?? 0,
    source: KarmaSource.fromWire(source),
    hashtag: hashtag,
    at: createdAt,
  );
}
