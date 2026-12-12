import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';

part 'push_test_result_dto.freezed.dart';
part 'push_test_result_dto.g.dart';

/// `response` of `POST /api/v1/push/admin/test/` on success:
/// `{sent, failed, skipped, deferred, retry_after}` (`skipped` is not
/// used).
@freezed
abstract class PushTestResultDto with _$PushTestResultDto {
  const factory PushTestResultDto({
    @Default(0) int sent,
    @Default(0) int failed,
    @Default(0) int deferred,
    @Default(0) int retryAfter,
  }) = _PushTestResultDto;

  const PushTestResultDto._();

  factory PushTestResultDto.fromJson(Map<String, dynamic> json) =>
      _$PushTestResultDtoFromJson(json);

  PushTestResult toDomain() => PushTestResult(
    sent: sent,
    failed: failed,
    deferred: deferred,
    retryAfter: retryAfter,
  );
}
