import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_team_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/team_member_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_team_repository.dart';

class InternTeamRepositoryImpl implements InternTeamRepository {
  const InternTeamRepositoryImpl(this._remote);

  final InternTeamRemoteDataSource _remote;

  @override
  Future<InternPage<TeamMember>> members({
    required int pageIndex,
    String search = '',
  }) => internItem(
    () async => internPage(
      await _remote.fetchMembers({
        ...PageIndexPaging.query(pageIndex),
        // With it, people of the same name stay in one order: nobody is
        // skipped between two pages.
        'sortBy': 'full_name',
        if (search.isNotEmpty) 'search': search,
      }),
      (json) => TeamMemberDto.fromJson(json).toDomain(),
      what: 'intern team member',
    ),
  );
}
