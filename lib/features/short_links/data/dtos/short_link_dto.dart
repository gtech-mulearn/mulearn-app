import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';

part 'short_link_dto.freezed.dart';
part 'short_link_dto.g.dart';

String? _text(String? v) => (v ?? '').trim().isEmpty ? null : v!.trim();

DateTime? _time(String? v) =>
    (v ?? '').isEmpty ? null : DateTime.tryParse(v!)?.toUtc();

/// One row of `url-shortener/list/` (`ShowShortenUrlsSerializer`). It has
/// no click count: the model's `count` column isn't serialized, so clicks
/// come only from `get-analytics/<id>/`.
@freezed
abstract class ShortLinkDto with _$ShortLinkDto {
  const factory ShortLinkDto({
    required String id,
    @Default('') String title,
    @Default('') String longUrl,
    @Default('') String shortUrl,
    String? createdBy,
    String? updatedBy,
    String? createdAt,
    String? updatedAt,
  }) = _ShortLinkDto;

  const ShortLinkDto._();

  factory ShortLinkDto.fromJson(Map<String, dynamic> json) =>
      _$ShortLinkDtoFromJson(json);

  ShortLink toDomain() => ShortLink(
    id: id,
    title: title.trim(),
    code: shortUrl.trim(),
    longUrl: longUrl.trim(),
    createdBy: _text(createdBy),
    updatedBy: _text(updatedBy),
    createdAt: _time(createdAt),
    updatedAt: _time(updatedAt),
  );
}
