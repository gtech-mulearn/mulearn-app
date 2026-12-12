// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_test_result_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PushTestResultDto _$PushTestResultDtoFromJson(Map<String, dynamic> json) =>
    _PushTestResultDto(
      sent: (json['sent'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
      deferred: (json['deferred'] as num?)?.toInt() ?? 0,
      retryAfter: (json['retry_after'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PushTestResultDtoToJson(_PushTestResultDto instance) =>
    <String, dynamic>{
      'sent': instance.sent,
      'failed': instance.failed,
      'deferred': instance.deferred,
      'retry_after': instance.retryAfter,
    };
