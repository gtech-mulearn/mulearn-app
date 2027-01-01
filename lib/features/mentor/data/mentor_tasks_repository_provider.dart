import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/mentor/data/mentor_tasks_data.dart';
import 'package:mulearn_app/features/mentor/domain/repositories/mentor_tasks_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mentor_tasks_repository_provider.g.dart';

@riverpod
MentorTasksRemoteDataSource mentorTasksRemoteDataSource(Ref ref) =>
    MentorTasksRemoteDataSource(ref.watch(dioProvider));

/// Presentation depends on the contract, not the implementation.
@riverpod
MentorTasksRepository mentorTasksRepository(Ref ref) =>
    MentorTasksRepositoryImpl(ref.watch(mentorTasksRemoteDataSourceProvider));
