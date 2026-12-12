// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_log_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorLogEntryDto _$ErrorLogEntryDtoFromJson(
  Map<String, dynamic> json,
) => _ErrorLogEntryDto(
  id: json['id'] as String? ?? '',
  timestamp:
      (json['timestamp'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  type:
      (json['type'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  message:
      (json['message'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  method:
      (json['method'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  path:
      (json['path'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  traceback:
      (json['traceback'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$ErrorLogEntryDtoToJson(_ErrorLogEntryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp,
      'type': instance.type,
      'message': instance.message,
      'method': instance.method,
      'path': instance.path,
      'traceback': instance.traceback,
    };
