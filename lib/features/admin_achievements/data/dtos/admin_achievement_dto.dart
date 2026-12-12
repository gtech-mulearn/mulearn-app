import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';

part 'admin_achievement_dto.freezed.dart';
part 'admin_achievement_dto.g.dart';

/// One `AchievementSerializer` row (`achievement_serializer.py`, all of the
/// model's fields plus `icon_url` and `has_achievement`); only what the
/// admin tool shows is read.
@freezed
abstract class AdminAchievementDto with _$AdminAchievementDto {
  const factory AdminAchievementDto({
    required String id,
    @Default('') String name,
    String? description,
    String? type,

    /// A JSON column: a list of strings in practice.
    @JsonKey(fromJson: _tagsFromJson) @Default(<String>[]) List<String> tags,
    @Default(false) bool hasVc,
  }) = _AdminAchievementDto;

  const AdminAchievementDto._();

  factory AdminAchievementDto.fromJson(Map<String, dynamic> json) =>
      _$AdminAchievementDtoFromJson(json);

  AdminAchievement toDomain() => AdminAchievement(
    id: id,
    name: name.trim(),
    description: description?.trim() ?? '',
    type: type?.trim() ?? '',
    tags: tags,
    hasVc: hasVc,
  );
}

List<String> _tagsFromJson(Object? json) => [
  if (json is List)
    for (final tag in json)
      if (tag is String && tag.trim().isNotEmpty) tag.trim(),
];
