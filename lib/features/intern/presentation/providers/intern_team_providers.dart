import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_team_providers.g.dart';

/// Who works in the intern's team, page by page; with a [search], those with
/// it in their name or μID.
@Riverpod(retry: noRetry)
class InternTeamController extends _$InternTeamController
    with PagedRowsNotifier<TeamMember> {
  @override
  Future<PagedRows<TeamMember>> build(String search) {
    ref
      ..keepRecent()
      ..watch(internTeamRepositoryProvider);
    return loadRows();
  }

  @override
  Future<InternPage<TeamMember>> fetchPage(int pageIndex) => ref
      .read(internTeamRepositoryProvider)
      .members(pageIndex: pageIndex, search: search);

  @override
  Object idOf(TeamMember row) => row.muid;
}
