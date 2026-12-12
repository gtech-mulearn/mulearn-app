import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_test_result.freezed.dart';

/// What a test push did (`DeliveryResult.as_dict`, `api/push/sender.py`):
/// the phones it [sent] to, those that [failed], those held for later
/// ([deferred]), and the seconds to wait when the sending budget was used
/// up ([retryAfter]).
@freezed
abstract class PushTestResult with _$PushTestResult {
  const factory PushTestResult({
    @Default(0) int sent,
    @Default(0) int failed,
    @Default(0) int deferred,
    @Default(0) int retryAfter,
  }) = _PushTestResult;
}
