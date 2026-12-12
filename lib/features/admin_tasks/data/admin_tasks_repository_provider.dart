import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/admin_tasks/data/admin_tasks_data.dart';
import 'package:mulearn_app/features/admin_tasks/domain/repositories/admin_tasks_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_tasks_repository_provider.g.dart';

@riverpod
AdminTasksRemoteDataSource adminTasksRemoteDataSource(Ref ref) =>
    AdminTasksRemoteDataSource(ref.watch(dioProvider));

/// Presentation depends on the contract, not the implementation.
@riverpod
AdminTasksRepository adminTasksRepository(Ref ref) =>
    AdminTasksRepositoryImpl(ref.watch(adminTasksRemoteDataSourceProvider));
