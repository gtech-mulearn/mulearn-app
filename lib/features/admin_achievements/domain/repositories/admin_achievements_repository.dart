import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/issued_achievement.dart';

/// The achievement catalogue, the log of issued achievements, and awarding
/// and revoking by hand (Admins, or anyone granted Achievement Management).
abstract class AdminAchievementsRepository {
  /// Every achievement; the backend doesn't page the catalogue.
  Future<List<AdminAchievement>> catalogue();

  /// One page of the issued log, newest first.
  Future<IssuedAchievementPage> issued({required int pageIndex});

  /// Gives the member with [muid] the achievement [achievementId], skipping
  /// its rules.
  Future<void> award({required String muid, required String achievementId});

  /// Takes [entry]'s achievement back from its member. [reason] goes to the
  /// achievement audit log.
  Future<void> revoke(IssuedAchievement entry, {required String reason});
}
