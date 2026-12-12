import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';

part 'karma_voucher_dto.freezed.dart';
part 'karma_voucher_dto.g.dart';

/// One `VoucherLogSerializer` row (`karma_voucher_serializer.py`): the list's
/// `data[]` and the reply to a create or an update. `user` and `task` are
/// the member's full name and the task's title; `created_by` and
/// `updated_by` are full names too.
@freezed
abstract class KarmaVoucherDto with _$KarmaVoucherDto {
  const factory KarmaVoucherDto({
    required String id,
    @Default('') String code,
    @Default('') String user,
    @Default('') String muid,
    @Default('') String task,
    @Default('') String hashtag,
    @Default(0) int karma,
    @Default('') String month,
    @Default(false) bool claimed,
    String? week,
    String? event,
    String? description,
    String? createdBy,
    String? createdAt,
  }) = _KarmaVoucherDto;

  const KarmaVoucherDto._();

  factory KarmaVoucherDto.fromJson(Map<String, dynamic> json) =>
      _$KarmaVoucherDtoFromJson(json);

  KarmaVoucher toDomain() => KarmaVoucher(
    id: id,
    code: code,
    memberName: user.trim(),
    muid: muid.trim(),
    taskTitle: task.trim(),
    hashtag: hashtag.trim(),
    karma: karma,
    month: month,
    claimed: claimed,
    week: _text(week),
    event: _text(event),
    description: _text(description),
    issuedBy: _text(createdBy),
    issuedAt: createdAt == null ? null : DateTime.tryParse(createdAt!),
  );

  static String? _text(String? value) {
    final text = value?.trim() ?? '';
    return text.isEmpty ? null : text;
  }
}
