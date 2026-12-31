import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';

/// The team the signed-in intern works in. Throws an `ApiException` on
/// failure.
abstract interface class InternTeamRepository {
  /// Who works in the team now, by name; with a [search], those with it in
  /// their name or μID. An `ApiException` of the kind `notFound`, with the
  /// reason, for someone who isn't working in one: their internship hasn't
  /// started, or is over.
  Future<InternPage<TeamMember>> members({
    required int pageIndex,
    String search = '',
  });
}
