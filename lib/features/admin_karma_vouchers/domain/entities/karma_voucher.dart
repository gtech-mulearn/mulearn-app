import 'package:freezed_annotation/freezed_annotation.dart';

part 'karma_voucher.freezed.dart';

/// Karma given by hand (`voucher_log`): a member, the task it's for, the
/// amount, and the month and week it counts towards. The member claims it
/// with its [code]; once [claimed] it can't be changed or deleted.
@freezed
abstract class KarmaVoucher with _$KarmaVoucher {
  const factory KarmaVoucher({
    required String id,
    required String code,
    required String memberName,
    required String muid,
    required String taskTitle,
    required String hashtag,
    required int karma,
    required String month,
    required bool claimed,

    /// `W1`–`W5`; missing on some imported vouchers.
    String? week,

    /// Set on vouchers imported from a spreadsheet for an event.
    String? event,
    String? description,
    String? issuedBy,
    DateTime? issuedAt,
  }) = _KarmaVoucher;
}

/// One page of vouchers and how many match in all.
typedef KarmaVoucherPage = ({
  List<KarmaVoucher> items,
  bool hasNext,
  int count,
});
