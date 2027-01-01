import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_team_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/team_member_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_members_page.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_team_repository.dart';

class InternTeamRepositoryImpl implements InternTeamRepository {
  const InternTeamRepositoryImpl(this._remote);

  final InternTeamRemoteDataSource _remote;

  @override
  Future<TeamMembersPage> members({
    required int pageIndex,
    String search = '',
  }) => internItem(() async {
    final body = await _remote.fetchMembers({
      ...PageIndexPaging.query(pageIndex),
      // With it, people of the same name stay in one order: nobody is
      // skipped between two pages.
      'sortBy': 'full_name',
      if (search.isNotEmpty) 'search': search,
    });
    return (
      team: parseEachOrReport(
        [?body['team']],
        (json) => InternTeamDto.fromJson(json).toDomain(),
        what: 'intern team',
      ).firstOrNull,
      members: internPage(
        body,
        (json) => TeamMemberDto.fromJson(json).toDomain(),
        what: 'intern team member',
      ),
    );
  });
}
