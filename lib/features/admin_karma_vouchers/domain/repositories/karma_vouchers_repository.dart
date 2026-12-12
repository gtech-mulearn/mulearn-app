import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher_draft.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/voucher_field.dart';

/// Karma vouchers: list, issue, edit and delete. The backend allows these to
/// Admins, Fellows and Associates.
///
/// A refused write throws an `ApiException` whose field errors are keyed by
/// [VoucherField] names (`member`, `hashtag`, …), whatever the backend
/// calls them.
abstract class KarmaVouchersRepository {
  /// One page of vouchers, newest first. [search] matches the member's
  /// name, the task title, the code, the month or week, and who issued it.
  Future<KarmaVoucherPage> vouchers({
    required int pageIndex,
    String search = '',
  });

  /// Issues [draft]; the backend emails the member the voucher.
  Future<KarmaVoucher> issue(KarmaVoucherDraft draft);

  /// Saves [fields] of [draft] to the unclaimed voucher [id].
  Future<KarmaVoucher> edit(
    String id,
    KarmaVoucherDraft draft,
    Set<VoucherField> fields,
  );

  /// Deletes the unclaimed voucher [id].
  Future<void> delete(String id);
}
