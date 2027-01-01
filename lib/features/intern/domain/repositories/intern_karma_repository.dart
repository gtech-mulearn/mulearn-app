import 'package:mulearn_app/features/intern/domain/entities/karma_history_page.dart';

/// Where the signed-in intern's karma came from. Throws an `ApiException` on
/// failure.
abstract interface class InternKarmaRepository {
  /// One page, newest first.
  Future<KarmaHistoryPage> history({required int pageIndex});
}
