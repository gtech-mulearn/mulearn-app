import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_members_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_team_providers.g.dart';

/// The intern's team, with the first page of its members or, with a [search],
/// of those with it in their name or μID: they come together. To load the
/// team again, invalidate this.
@Riverpod(retry: noRetry)
Future<TeamMembersPage> firstTeamMembers(Ref ref, String search) {
  // As long as the list below, which has its first page from here.
  ref.keepRecent();
  return ref
      .watch(internTeamRepositoryProvider)
      .members(pageIndex: 1, search: search);
}

/// Who works in the intern's team, page by page; with a [search], those with
/// it in their name or μID.
@Riverpod(retry: noRetry)
class InternTeamController extends _$InternTeamController
    with PagedRowsNotifier<TeamMember> {
  late Future<TeamMembersPage> _first;

  @override
  Future<PagedRows<TeamMember>> build(String search) {
    ref.keepRecent();
    _first = ref.watch(firstTeamMembersProvider(search).future);
    return loadRows();
  }

  @override
  Future<InternPage<TeamMember>> fetchPage(int pageIndex) async {
    final page = await (pageIndex == 1
        ? _first
        : ref
              .read(internTeamRepositoryProvider)
              .members(pageIndex: pageIndex, search: search));
    return page.members;
  }

  @override
  Object idOf(TeamMember row) => row.muid;
}
