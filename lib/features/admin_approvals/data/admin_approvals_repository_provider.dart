import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/admin_approvals/data/datasources/admin_approvals_remote_datasource.dart';
import 'package:mulearn_app/features/admin_approvals/data/repositories/admin_approvals_repository_impl.dart';
import 'package:mulearn_app/features/admin_approvals/domain/repositories/admin_approvals_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_approvals_repository_provider.g.dart';

/// Presentation depends on the [AdminApprovalsRepository] contract
/// (rules.md §2/§5).
@riverpod
AdminApprovalsRepository adminApprovalsRepository(Ref ref) =>
    AdminApprovalsRepositoryImpl(
      AdminApprovalsRemoteDataSource(ref.watch(dioProvider)),
    );
