import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_overview_provider.g.dart';

/// Where the signed-in intern stands; null when they are in no team.
@Riverpod(retry: noRetry)
Future<InternOverview?> internOverview(Ref ref) =>
    ref.watch(internOverviewRepositoryProvider).overview();

/// Whether the intern can add and change things. An intern whose internship
/// ended, or who is in no team, can only read. While that isn't known the
/// app offers everything: the backend refuses what isn't allowed.
@riverpod
bool internCanWork(Ref ref) => switch (ref.watch(internOverviewProvider)) {
  AsyncValue(hasValue: true, value: null) => false,
  AsyncValue(value: InternOverview(status: InternStatus.inactive)) => false,
  _ => true,
};
