import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

/// After a change, and on a pull, nothing about it stays as it was: all that
/// was asked for before is asked for again.
void main() {
  // Today is looked at again when the app comes back.
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  setUp(() {
    adapter = internAdapter();
    container = ProviderContainer.test(
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(
          TokenStorage(FakeSecureStorage()),
        ),
        clockProvider.overrideWithValue(() => internTestNow),
      ],
    );
  });

  /// Shows [providers], calls [reload], and expects each request again.
  Future<void> check(
    List<ProviderListenable<AsyncValue<Object?>>> providers,
    void Function() reload,
  ) async {
    final shown = [
      for (final provider in providers) container.listen(provider, (_, _) {}),
    ];
    Future<void> settle() async {
      await pumpEventQueue(times: 100);
      for (final (i, each) in shown.indexed) {
        expect(each.read().error, isNull, reason: '${providers[i]}');
        expect(each.read().isLoading, isFalse, reason: '${providers[i]}');
      }
    }

    await settle();
    final asked = [for (final request in adapter.requests) '${request.uri}'];
    expect(asked, hasLength(providers.length));

    reload();
    await settle();
    expect(
      adapter.requests.skip(asked.length).map((request) => '${request.uri}'),
      unorderedEquals(asked),
    );
  }

  test('timesheets, and what decides which days can be logged', () async {
    adapter.routes['GET $internBase/timesheets/sheet/'] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_timesheet'));
    await check([
      monthTimesheetsProvider(DateTime(2026, 12)),
      internTimesheetsControllerProvider,
      internTimesheetProvider('sheet'),
      timesheetPrefillProvider,
      approvedLeaveProvider,
    ], () => container.read(timesheetActionsProvider.notifier).reload());
  });

  test('leave, also in the calendar of the timesheets', () async {
    serveInternLeave(adapter, 'leave-trip');
    await check([
      internLeavesControllerProvider,
      internLeaveProvider('leave-trip'),
      leaveDaysApprovedProvider,
      approvedLeaveProvider,
    ], () => container.read(leaveActionsProvider.notifier).reload());
  });

  test('monthly reviews', () async {
    adapter.routes['GET $internBase/monthly-reviews/review-nov/'] = (_) =>
        FakeResponse(200, loadFixture('serializer/intern_review'));
    await check([
      internReviewsControllerProvider,
      internReviewProvider('review-nov'),
      reviewMonthProvider,
    ], () => container.read(reviewActionsProvider.notifier).reload());
  });
}
