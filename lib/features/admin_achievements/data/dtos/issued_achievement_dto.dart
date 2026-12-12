import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/issued_achievement.dart';

part 'issued_achievement_dto.freezed.dart';
part 'issued_achievement_dto.g.dart';

/// One row of `achievement/issued-log/` (`AchievementLogListAPIView`, built
/// by hand in the view). It has no achievement id: only its name.
@freezed
abstract class IssuedAchievementDto with _$IssuedAchievementDto {
  const factory IssuedAchievementDto({
    required String id,
    @Default('') String muid,
    @Default('') String userName,
    @Default('') String achievementName,
    @Default(false) bool isIssued,
    String? createdAt,
    String? issuedBy,
  }) = _IssuedAchievementDto;

  const IssuedAchievementDto._();

  factory IssuedAchievementDto.fromJson(Map<String, dynamic> json) =>
      _$IssuedAchievementDtoFromJson(json);

  IssuedAchievement toDomain() => IssuedAchievement(
    id: id,
    muid: muid.trim(),
    memberName: userName.trim(),
    achievementName: achievementName.trim(),
    issued: isIssued,
    issuedAt: createdAt == null ? null : DateTime.tryParse(createdAt!),
    issuedBy: (issuedBy?.trim().isEmpty ?? true) ? null : issuedBy!.trim(),
  );
}
