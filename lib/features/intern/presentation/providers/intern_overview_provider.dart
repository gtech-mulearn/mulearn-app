import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_overview_provider.g.dart';

/// Where the signed-in intern stands; null when they are in no team.
@Riverpod(retry: noRetry)
Future<InternOverview?> internOverview(Ref ref) =>
    ref.watch(internOverviewRepositoryProvider).overview();
