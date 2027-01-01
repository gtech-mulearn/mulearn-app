import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_paths.dart';

/// A μID is made of someone's name, so it can have any character. Whatever
/// it has, it stays one part of the path.
void main() {
  const muid = 'a/b?c=1#d&e@mulearn';
  const escaped = 'a%2Fb%3Fc%3D1%23d%26e%40mulearn';

  for (final (name, path, expected) in [
    (
      'profile',
      ApiPaths.publicUserProfile(muid),
      '/api/v1/dashboard/profile/user-profile/$escaped/',
    ),
    (
      'activity',
      ApiPaths.publicUserLog(muid),
      '/api/v1/dashboard/profile/user-log/$escaped/',
    ),
    (
      'levels',
      ApiPaths.publicUserLevels(muid),
      '/api/v1/dashboard/profile/get-user-levels/$escaped/',
    ),
    (
      'links',
      ApiPaths.publicSocials(muid),
      '/api/v1/dashboard/profile/socials/$escaped/',
    ),
    (
      'badges',
      ApiPaths.badges(muid),
      '/api/v1/dashboard/profile/badges/$escaped',
    ),
    (
      'achievements',
      ApiPaths.userAchievements(muid),
      '/api/v1/dashboard/achievement/list/user/$escaped/',
    ),
    (
      'connected ids',
      ApiPaths.qseverseConnectedUsers(muid),
      '/api/v1/integrations/qseverse/connected-users/search'
          '?key=muid&value=$escaped',
    ),
  ]) {
    test('someone’s $name', () => expect(path, expected));
  }
}
