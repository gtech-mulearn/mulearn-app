import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/projects/domain/entities/project.dart';
import 'package:mulearn_app/features/projects/domain/entities/project_sort.dart';
import 'package:mulearn_app/features/projects/domain/repositories/projects_repository.dart';
import 'package:mulearn_app/features/projects/presentation/providers/projects_providers.dart';

/// Two pages per order; rows are named after the order and page.
class _Repo implements ProjectsRepository {
  final asked = <(ProjectSort, int)>[];

  @override
  Future<ProjectPage> feed({
    String search = '',
    ProjectSort sort = ProjectSort.recent,
    int pageIndex = 1,
  }) async {
    asked.add((sort, pageIndex));
    return (
      items: [
        Project(
          id: '${sort.name}-$pageIndex',
          title: '${sort.label} page $pageIndex',
          description: '',
          status: ProjectStatus.published,
          ownerName: 'QA Student One',
          createdAt: DateTime(2026, 11, 10),
        ),
      ],
      hasNext: pageIndex == 1,
    );
  }

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('each order pages in its own order and keeps its own rows', () async {
    final repo = _Repo();
    final c = ProviderContainer(
      overrides: [projectsRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(c.dispose);
    final recent = projectsFeedProvider('');
    final oldest = projectsFeedProvider('', sort: ProjectSort.oldest);
    List<String> ids(ProjectsFeedProvider p) => [
      for (final p in c.read(p).value!.items) p.id,
    ];

    final subRecent = c.listen(recent, (_, _) {});
    addTearDown(subRecent.close);
    await c.read(recent.future);

    final subOldest = c.listen(oldest, (_, _) {});
    addTearDown(subOldest.close);
    await c.read(oldest.future);
    await c.read(oldest.notifier).loadMore();
    expect(ids(oldest), ['oldest-1', 'oldest-2']);

    await c.read(recent.notifier).loadMore();
    expect(ids(recent), ['recent-1', 'recent-2']);
    expect(ids(oldest), ['oldest-1', 'oldest-2'], reason: 'kept apart');

    expect(repo.asked, [
      (ProjectSort.recent, 1),
      (ProjectSort.oldest, 1),
      (ProjectSort.oldest, 2),
      (ProjectSort.recent, 2),
    ]);
  });
}
