import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_karma_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_leaderboard_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_overview_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_tasks_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_team_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/leave_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/reviews_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/datasources/timesheets_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_karma_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_leaderboard_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_overview_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_tasks_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_team_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/leave_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/reviews_repository_impl.dart';
import 'package:mulearn_app/features/intern/data/repositories/timesheets_repository_impl.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_karma_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_leaderboard_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_overview_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_tasks_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_team_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/leave_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/reviews_repository.dart';
import 'package:mulearn_app/features/intern/domain/repositories/timesheets_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_repositories.g.dart';

// The feature's repositories. Presentation depends on their contracts.

@riverpod
InternOverviewRepository internOverviewRepository(Ref ref) =>
    InternOverviewRepositoryImpl(
      InternOverviewRemoteDataSource(ref.watch(dioProvider)),
    );

@riverpod
InternTasksRepository internTasksRepository(Ref ref) =>
    InternTasksRepositoryImpl(
      InternTasksRemoteDataSource(ref.watch(dioProvider)),
    );

@riverpod
TimesheetsRepository timesheetsRepository(Ref ref) => TimesheetsRepositoryImpl(
  TimesheetsRemoteDataSource(ref.watch(dioProvider)),
);

@riverpod
LeaveRepository leaveRepository(Ref ref) =>
    LeaveRepositoryImpl(LeaveRemoteDataSource(ref.watch(dioProvider)));

@riverpod
ReviewsRepository reviewsRepository(Ref ref) =>
    ReviewsRepositoryImpl(ReviewsRemoteDataSource(ref.watch(dioProvider)));

@riverpod
InternTeamRepository internTeamRepository(Ref ref) => InternTeamRepositoryImpl(
  InternTeamRemoteDataSource(ref.watch(dioProvider)),
);

@riverpod
InternLeaderboardRepository internLeaderboardRepository(Ref ref) =>
    InternLeaderboardRepositoryImpl(
      InternLeaderboardRemoteDataSource(ref.watch(dioProvider)),
    );

@riverpod
InternKarmaRepository internKarmaRepository(Ref ref) =>
    InternKarmaRepositoryImpl(
      InternKarmaRemoteDataSource(ref.watch(dioProvider)),
    );
