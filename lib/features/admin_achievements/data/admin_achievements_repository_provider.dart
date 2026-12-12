import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/admin_achievements/data/datasources/admin_achievements_remote_datasource.dart';
import 'package:mulearn_app/features/admin_achievements/data/repositories/admin_achievements_repository_impl.dart';
import 'package:mulearn_app/features/admin_achievements/domain/repositories/admin_achievements_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_achievements_repository_provider.g.dart';

/// Presentation depends on the [AdminAchievementsRepository] contract.
@riverpod
AdminAchievementsRepository adminAchievementsRepository(Ref ref) =>
    AdminAchievementsRepositoryImpl(
      AdminAchievementsRemoteDataSource(ref.watch(dioProvider)),
    );
