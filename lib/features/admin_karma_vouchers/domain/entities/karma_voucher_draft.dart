import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/voucher_field.dart';

part 'karma_voucher_draft.freezed.dart';

/// The months a voucher can be for: the backend's `ALLOWED_MONTHS`
/// (`karma_voucher_serializer.py`).
const voucherMonths = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// The weeks of a month a voucher can be for: the backend's
/// `ALLOWED_WEEKS`.
const voucherWeeks = ['W1', 'W2', 'W3', 'W4', 'W5'];

/// What the issue and edit forms send.
@freezed
abstract class KarmaVoucherDraft with _$KarmaVoucherDraft {
  const factory KarmaVoucherDraft({
    /// The member's muid or email.
    required String member,

    /// The task's hashtag, exactly as on the task.
    required String hashtag,
    required int? karma,
    required String? month,
    required String? week,
  }) = _KarmaVoucherDraft;

  const KarmaVoucherDraft._();

  /// [voucher] as it is now, to edit.
  factory KarmaVoucherDraft.of(KarmaVoucher voucher) => KarmaVoucherDraft(
    member: voucher.muid,
    hashtag: voucher.hashtag,
    karma: voucher.karma,
    month: voucher.month,
    week: voucher.week,
  );

  /// What's wrong, field by field, looking only at [fields] (an edit checks
  /// only what it changes). Empty when it can be sent.
  Map<VoucherField, String> problems([
    Iterable<VoucherField> fields = VoucherField.values,
  ]) => {
    for (final field in fields)
      if (_problem(field) case final problem?) field: problem,
  };

  String? _problem(VoucherField field) => switch (field) {
    VoucherField.member =>
      member.trim().isEmpty ? "Enter the member's muid or email." : null,
    VoucherField.hashtag =>
      hashtag.trim().isEmpty ? "Enter the task's hashtag." : null,
    VoucherField.karma => (karma ?? 0) <= 0 ? 'Enter an amount above 0.' : null,
    VoucherField.month =>
      voucherMonths.contains(month) ? null : 'Pick a month.',
    VoucherField.week => voucherWeeks.contains(week) ? null : 'Pick a week.',
  };

  /// The fields that differ from [voucher], to send as an edit.
  Set<VoucherField> changesFrom(KarmaVoucher voucher) => {
    if (member.trim() != voucher.muid) VoucherField.member,
    if (hashtag.trim() != voucher.hashtag) VoucherField.hashtag,
    if (karma != voucher.karma) VoucherField.karma,
    if (month != voucher.month) VoucherField.month,
    if (week != voucher.week) VoucherField.week,
  };
}
