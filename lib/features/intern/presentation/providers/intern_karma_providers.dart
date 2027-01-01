import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_entry.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_history_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_karma_providers.g.dart';

/// The first page of the karma history, with the tasks whose karma isn't
/// decided yet: they come together. To load the history again, invalidate
/// this.
@Riverpod(retry: noRetry)
Future<KarmaHistoryPage> newestKarma(Ref ref) =>
    ref.watch(internKarmaRepositoryProvider).history(pageIndex: 1);

/// Where the intern's karma came from, page by page, newest first.
@Riverpod(retry: noRetry)
class InternKarmaController extends _$InternKarmaController
    with PagedRowsNotifier<KarmaEntry> {
  late Future<KarmaHistoryPage> _first;

  @override
  Future<PagedRows<KarmaEntry>> build() {
    _first = ref.watch(newestKarmaProvider.future);
    return loadRows();
  }

  @override
  Future<InternPage<KarmaEntry>> fetchPage(int pageIndex) async {
    final page = await (pageIndex == 1
        ? _first
        : ref
              .read(internKarmaRepositoryProvider)
              .history(pageIndex: pageIndex));
    return page.entries;
  }

  @override
  Object idOf(KarmaEntry row) => row.id;
}
