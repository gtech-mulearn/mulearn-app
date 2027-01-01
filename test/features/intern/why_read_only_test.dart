import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _status = 'GET $internBase/overview/status/';
const _prefill = 'GET $internBase/timesheets/prefill/';

/// Why an intern can only read, put together from two answers.
void main() {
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

  FakeResponse status(String status) =>
      FakeResponse(200, internFixture('intern_status', {'status': status}));
  final noTeam = FakeResponse(
    400,
    loadFixture('serializer/intern_status_no_team'),
  );
  final prefill = internAdapter().routes[_prefill]!;
  FakeResponse refused(String name) => FakeResponse(
    400,
    loadFixture('serializer/intern_timesheet_prefill_$name'),
  );
  final notActive = internRefusal('Not an active intern.');
  final down = internRefusal('Down.', status: 500);

  /// Everything it said, the latest last.
  Future<List<String?>> show() async {
    final said = <String?>[];
    container.listen(
      whyReadOnlyProvider,
      (_, now) => said.add(now),
      fireImmediately: true,
    );
    await pumpEventQueue(times: 100);
    return said;
  }

  const ended = 'Your internship ended on 05 Jan 2027.';
  const starts = 'Your internship starts on 01 Feb 2027.';
  const inactive = 'Your internship isn’t active.';

  for (final (who, theirStatus, theirPrefill, why) in [
    ('someone active', status('ACTIVE'), null, null),
    ('someone at risk', status('AT_RISK'), null, null),
    (
      'someone on leave',
      status('ON_LEAVE'),
      FakeResponse(
        200,
        loadFixture('serializer/intern_timesheet_prefill_on_leave'),
      ),
      null,
    ),
    ('someone in no team', noTeam, notActive, 'You’re not in an intern team.'),
    (
      'someone who hasn’t started, though they are "active"',
      status('ACTIVE'),
      refused('upcoming'),
      starts,
    ),
    ('someone who was made inactive', status('INACTIVE'), notActive, inactive),
    ('after the internship', status('INACTIVE'), refused('ended'), ended),
    (
      'before the night that makes them inactive',
      status('ACTIVE'),
      refused('ended'),
      ended,
    ),
    ('someone inactive, all else unknown', status('INACTIVE'), down, inactive),
    (
      'someone of whom only the refusal is known',
      down,
      refused('ended'),
      ended,
    ),
    (
      'someone refused without a reason',
      down,
      notActive,
      'Not an active intern.',
    ),
    ('someone of whom nothing is known', down, down, null),
  ]) {
    test(who, () async {
      adapter.routes[_status] = (_) => theirStatus;
      adapter.routes[_prefill] = theirPrefill == null
          ? prefill
          : (_) => theirPrefill;
      final said = await show();
      // Everything is offered until it is known.
      expect(said.first, isNull);
      expect(said.last, why);
    });
  }

  test('is asked for again, and stays when that fails', () async {
    adapter
      ..routes[_status] = ((_) => status('INACTIVE'))
      ..routes[_prefill] = (_) => notActive;
    final said = await show();
    expect(said, [null, inactive]);

    adapter
      ..routes[_status] = ((_) => down)
      ..routes[_prefill] = (_) => down;
    invalidateWhyReadOnly(container.invalidate);
    await pumpEventQueue(times: 100);
    expect(said, [null, inactive]);

    adapter
      ..routes[_status] = ((_) => status('ACTIVE'))
      ..routes[_prefill] = prefill;
    invalidateWhyReadOnly(container.invalidate);
    await pumpEventQueue(times: 100);
    expect(said.last, isNull);
    expect(sentTo(adapter, _status), hasLength(3));
    expect(sentTo(adapter, _prefill), hasLength(3));
  });
}
