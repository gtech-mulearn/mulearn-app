import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheet_prefill_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'why_read_only.g.dart';

/// Why the intern can't add or change anything now, as a sentence. Null when
/// they can, and while it isn't known: the backend refuses what isn't
/// allowed.
///
/// Their status doesn't tell whether the internship has started, or ended
/// just now. The backend says so when it is asked what a timesheet can name,
/// and refuses leave, reviews and changes to tasks for the same reason.
@riverpod
String? whyReadOnly(Ref ref) => switch ((
  ref.watch(internOverviewProvider),
  ref.watch(timesheetPrefillProvider).value,
)) {
  (AsyncValue(hasValue: true, value: null), _) =>
    'You’re not in an intern team.',
  (_, TimesheetPrefill(:final refusal?, lastDay: _?)) => refusal,
  (AsyncValue(value: InternOverview(status: InternStatus.inactive)), _) =>
    'Your internship isn’t active.',
  (_, TimesheetPrefill(:final refusal?)) => refusal,
  _ => null,
};

/// Loads again what [whyReadOnlyProvider] is made of. Pass `ref.invalidate`.
void invalidateWhyReadOnly(
  void Function(ProviderOrFamily provider) invalidate,
) {
  invalidate(internOverviewProvider);
  invalidate(timesheetPrefillProvider);
}
