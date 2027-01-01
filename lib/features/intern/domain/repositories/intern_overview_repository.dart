import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';

/// Where the signed-in intern stands. Throws an `ApiException` on failure.
abstract interface class InternOverviewRepository {
  /// Null for someone who has the Intern role but is in no team.
  Future<InternOverview?> overview();
}
