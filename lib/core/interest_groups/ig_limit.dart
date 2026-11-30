import 'package:mulearn_app/core/utils/level_label.dart';

/// How many interest groups a learner can be in: 3, or 6 from Level 5.
/// The server enforces it on join (`InterestGroupMembershipAPI`); this is
/// what the app says and checks first.
int learnerGroupLimit(String? level) => levelNumber(level) >= 5 ? 6 : 3;

/// What a learner at the cap is told when they try to join another group.
/// Below Level 5 it also says what reaching Level 5 unlocks.
String igCapMessage({required int joined, required int limit}) {
  final unlock = limit < 6
      ? 'Reach Level 5 to join up to 6, or leave one to join another.'
      : 'Leave one to join another.';
  return "You're in $joined of $limit groups. $unlock";
}
