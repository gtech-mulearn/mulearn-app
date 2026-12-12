import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/admin_interest_groups/data/admin_interest_groups_data.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/repositories/admin_interest_groups_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_interest_groups_repository_provider.g.dart';

@riverpod
AdminInterestGroupsRemoteDataSource adminInterestGroupsRemoteDataSource(
  Ref ref,
) => AdminInterestGroupsRemoteDataSource(ref.watch(dioProvider));

/// Presentation depends on the contract, not the implementation.
@riverpod
AdminInterestGroupsRepository adminInterestGroupsRepository(Ref ref) =>
    AdminInterestGroupsRepositoryImpl(
      ref.watch(adminInterestGroupsRemoteDataSourceProvider),
    );
