import 'package:mulearn_app/core/session/role_titles.dart';

/// The role group a user's `rank` is counted in, or null when it is a place
/// among everyone else, which is what the Students board lists. The backend
/// ranks mentors among mentors, then enablers among enablers
/// (`get_karma_rank`).
String? rankRoleGroup(List<String> roles) {
  for (final role in const [RoleTitles.mentor, RoleTitles.enabler]) {
    if (roles.contains(role)) return role;
  }
  return null;
}

/// "Rank", or "Mentor rank" / "Enabler rank" for a rank within that group.
String rankLabel(List<String> roles) {
  final group = rankRoleGroup(roles);
  return group == null ? 'Rank' : '$group rank';
}
