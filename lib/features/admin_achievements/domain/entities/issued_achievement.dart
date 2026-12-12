import 'package:freezed_annotation/freezed_annotation.dart';

part 'issued_achievement.freezed.dart';

/// One achievement a member holds (`user_achievements_log`), whoever gave
/// it: the rules, the member's own claim or an admin.
@freezed
abstract class IssuedAchievement with _$IssuedAchievement {
  const factory IssuedAchievement({
    /// The log entry's id.
    required String id,
    required String muid,
    required String memberName,
    required String achievementName,
    required bool issued,
    DateTime? issuedAt,

    /// Who last changed the entry; for an admin award, that admin.
    String? issuedBy,
  }) = _IssuedAchievement;
}

/// One page of the log and how many entries there are in all.
typedef IssuedAchievementPage = ({
  List<IssuedAchievement> items,
  bool hasNext,
  int count,
});
