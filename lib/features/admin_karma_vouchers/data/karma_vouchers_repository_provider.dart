import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/data/datasources/karma_vouchers_remote_datasource.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/data/repositories/karma_vouchers_repository_impl.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/repositories/karma_vouchers_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'karma_vouchers_repository_provider.g.dart';

/// Presentation depends on the [KarmaVouchersRepository] contract.
@riverpod
KarmaVouchersRepository karmaVouchersRepository(Ref ref) =>
    KarmaVouchersRepositoryImpl(
      KarmaVouchersRemoteDataSource(ref.watch(dioProvider)),
    );
