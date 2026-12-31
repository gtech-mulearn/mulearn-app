import 'package:mulearn_app/features/intern/data/datasources/intern_overview_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_overview_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_overview_repository.dart';

class InternOverviewRepositoryImpl implements InternOverviewRepository {
  const InternOverviewRepositoryImpl(this._remote);

  final InternOverviewRemoteDataSource _remote;

  // "Not an intern." is null: the role, but no team.
  @override
  Future<InternOverview?> overview() => internCallOrNull(
    () async =>
        InternOverviewDto.fromJson(await _remote.fetchStatus()).toDomain(),
  );
}
