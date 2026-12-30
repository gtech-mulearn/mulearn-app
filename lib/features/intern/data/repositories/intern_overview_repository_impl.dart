import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_overview_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_overview_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_overview_repository.dart';

class InternOverviewRepositoryImpl implements InternOverviewRepository {
  const InternOverviewRepositoryImpl(this._remote);

  final InternOverviewRemoteDataSource _remote;

  @override
  Future<InternOverview?> overview() async {
    try {
      return await internCall(
        () async =>
            InternOverviewDto.fromJson(await _remote.fetchStatus()).toDomain(),
      );
    } on ApiException catch (e) {
      // "Not an intern.": the role, but no team.
      if (e.statusCode == 400) return null;
      rethrow;
    }
  }
}
