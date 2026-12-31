import 'package:freezed_annotation/freezed_annotation.dart';

part 'karma_distribution_entry.freezed.dart';

/// How much of someone's karma comes from one place: an event, an interest
/// group, their internship, or a kind of task — pure Dart domain entity
/// (rules.md §2).
@freezed
abstract class KarmaDistributionEntry with _$KarmaDistributionEntry {
  const factory KarmaDistributionEntry({
    required String source,
    required num karma,
  }) = _KarmaDistributionEntry;
}
