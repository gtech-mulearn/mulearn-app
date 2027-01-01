import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_karma_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/karma_entry_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/pending_karma_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_history_page.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_karma_repository.dart';

class InternKarmaRepositoryImpl implements InternKarmaRepository {
  const InternKarmaRepositoryImpl(this._remote);

  final InternKarmaRemoteDataSource _remote;

  @override
  Future<KarmaHistoryPage> history({required int pageIndex}) =>
      internCall(() async {
        final body = await _remote.fetchPage({
          ...PageIndexPaging.query(pageIndex),
          // Without one, rows can move between pages.
          'sortBy': '-created_at',
        });
        return (
          entries: internPage(
            body,
            (json) => KarmaEntryDto.fromJson(json).toDomain(),
            what: 'karma entry',
          ),
          pending: parseEachOrReport(
            objectsIn(body['pending_appraisal']),
            (json) => PendingKarmaDto.fromJson(json).toDomain(),
            what: 'task waiting for its karma',
          ),
        );
      });
}
