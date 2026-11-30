import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_level.dart';

/// How far the learner is from leaving their own level.
class LevelProgress {
  const LevelProgress({required this.earned, required this.target, this.group});

  /// Karma from this level's tasks that counts towards [target].
  final int earned;

  /// The level's own `karma` in `get-user-levels`.
  final int target;

  /// The interest group [earned] comes from, where only one group counts.
  final String? group;

  int get remaining => target - earned;

  double get fraction => earned / target;
}

/// From this level up, only the best single interest group counts.
const int _oneGroupFrom = 4;

/// People at this level or above have no figure: learners at Levels 6 and 7
/// have earned nothing from the levels below theirs, so no rule explains how
/// they got there.
const int _unknownFrom = 5;

/// Progress through [level], the learner's current one, by the rule the
/// μLearn Discord bot levels people up with (`check_level_passed`): the
/// karma earned from that level's own tasks reaches `level.karma`, counted
/// across all groups at Levels 1–3 and within one group at Level 4.
///
/// It is an estimate: the app sees each finished task once, at its listed
/// karma, while the server adds up every award.
///
/// Null when there is nothing honest to show: from Level 5, without a target,
/// or when the target looks met but the server hasn't moved the learner on.
LevelProgress? levelProgress(UserLevel level) {
  final number = levelNumber(level.name);
  final target = level.karma.toInt();
  if (number >= _unknownFrom || target <= 0) return null;

  var earned = 0;
  String? group;
  final done = level.tasks.where((t) => t.completed);
  if (number < _oneGroupFrom) {
    earned = done.fold(0, (sum, t) => sum + t.karma.toInt());
  } else {
    final byGroup = <String?, int>{};
    for (final task in done) {
      final id = task.interestGroup?.id;
      final sum = (byGroup[id] ?? 0) + task.karma.toInt();
      byGroup[id] = sum;
      if (sum > earned) {
        earned = sum;
        group = task.interestGroup?.name;
      }
    }
  }
  if (earned >= target) return null;
  return LevelProgress(earned: earned, target: target, group: group);
}
