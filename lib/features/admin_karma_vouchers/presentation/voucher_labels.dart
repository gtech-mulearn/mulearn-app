import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';

/// "W2" as people read it: "Week 2". Anything else is shown as it is.
String voucherWeekLabel(String week) {
  final number = RegExp(r'^W(\d)$').firstMatch(week)?.group(1);
  return number == null ? week : 'Week $number';
}

/// What the voucher counts towards: "March · Week 2", or the event for an
/// imported event voucher with no month.
String voucherPeriod(KarmaVoucher voucher) {
  final parts = [
    if (voucher.month.isNotEmpty) voucher.month,
    if (voucher.week case final week?) voucherWeekLabel(week),
  ];
  return parts.isEmpty ? (voucher.event ?? '') : parts.join(' · ');
}

/// "+150", for a karma amount.
String voucherKarma(int karma) => '+${formatCount(karma)}';
