import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/push_admin/data/dtos/push_admin_dtos.dart';
import 'package:mulearn_app/features/push_admin/data/push_admin_paths.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';
import 'package:mulearn_app/features/push_admin/presentation/push_rule_labels.dart';
import 'package:mulearn_app/features/push_admin/presentation/screens/push_settings_screen.dart';

import '../../support/fake_http_adapter.dart';

const _get = 'GET ${PushAdminPaths.config}';
const _patch = 'PATCH ${PushAdminPaths.config}';

Map<String, dynamic> _ok(Object? response) => {
  'hasError': false,
  'statusCode': 200,
  'message': {'general': <String>[]},
  'response': response,
};

Map<String, dynamic> _failure(String message) => {
  'hasError': true,
  'statusCode': 400,
  'message': {
    'general': [message],
  },
  'response': <String, dynamic>{},
};

/// `GET /push/admin/config/` as `AdminConfigAPI` returns it, with [global]
/// over the defaults and the backend's own rule settings.
Map<String, dynamic> _config({
  bool configured = true,
  bool paused = false,
  bool streak = true,
  bool karma = true,
  Map<String, Object?> global = const {},
  Map<String, Object?>? limits,
}) => {
  'configured': configured,
  'global': {
    'kill_switch': paused,
    'default_timezone': 'Asia/Kolkata',
    'daily_cap': 6,
    'engagement_daily_cap': 1,
    'max_per_minute': 6000,
    'default_quiet_start': 22,
    'default_quiet_end': 8,
    'nudge_window_start': 10,
    'nudge_window_end': 20,
    'fatigue_lookback_days': 14,
    'max_backoff_days': 14,
    'chunk_size': 1000,
    ...global,
  },
  'rules': {
    'COMEBACK': {
      'enabled': true,
      'weight': 40,
      'urgent': false,
      'tiers_days': [3, 7, 14, 30],
      'variants': <Object>[],
    },
    'MEETING_SOON': {
      'enabled': true,
      'weight': 90,
      'urgent': true,
      'lead_minutes_min': 60,
      'lead_minutes_max': 120,
    },
    'STREAK_RESCUE': {
      'enabled': streak,
      'weight': 70,
      'urgent': false,
      'min_streak_days': 2,
      'local_hour_start': 18,
      'local_hour_end': 20,
      'cooldown_hours': 24,
    },
  },
  'types': {'LC_JOIN_REQUEST': true, 'KARMA_AWARDED': karma},
  'limits': ?limits,
};

FakeResponse Function(RequestOptions) _reply(Map<String, dynamic> config) =>
    (_) => FakeResponse(200, _ok(config));

Future<void> _settle(WidgetTester tester, [int frames = 8]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _pump(WidgetTester tester, FakeHttpAdapter adapter) async {
  FlavorConfig.initialize(Flavor.dev);
  final container = ProviderContainer(
    retry: (_, __) => null,
    overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
  );
  addTearDown(container.dispose);
  final router = GoRouter(
    initialLocation: RoutePaths.adminPushSettings,
    routes: [
      GoRoute(
        path: RoutePaths.adminPushSettings,
        builder: (_, __) => const PushSettingsScreen(),
      ),
    ],
  );
  addTearDown(router.dispose);
  // Tall enough for every section without scrolling.
  tester.view.physicalSize = const Size(1080, 7200);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await _settle(tester);
}

List<Object?> _patches(FakeHttpAdapter adapter) => [
  for (final r in adapter.requests)
    if (r.method == 'PATCH') r.data,
];

int _gets(FakeHttpAdapter adapter) =>
    adapter.requests.where((r) => r.method == 'GET').length;

MuSwitchTile _switch(WidgetTester tester, String label) =>
    tester.widget<MuSwitchTile>(find.widgetWithText(MuSwitchTile, label));

void main() {
  testWidgets('shows the engine settings and nothing else', (tester) async {
    final adapter = FakeHttpAdapter({_get: _reply(_config())});
    await _pump(tester, adapter);

    expect(find.text('Push settings'), findsOneWidget);
    expect(_switch(tester, 'Pause all pushes').value, isFalse);
    expect(find.text('Pushes per person a day'), findsOneWidget);
    expect(find.text('6,000 a minute'), findsOneWidget);
    // Each time holds together (a no-break space before AM or PM), so a
    // range only wraps at its dash.
    expect(find.text('10:00\u00A0PM – 8:00\u00A0AM'), findsOneWidget);
    expect(find.text('10:00\u00A0AM – 8:00\u00A0PM'), findsOneWidget);
    // Reminders by weight, in words.
    final reminders = [
      'Circle meeting soon',
      'Keep the streak',
      'Come back',
    ].map((t) => tester.getTopLeft(find.text(t)).dy).toList();
    expect(reminders, [...reminders]..sort());
    expect(_switch(tester, 'Karma awarded').value, isTrue);
    expect(_switch(tester, 'Circle join request').value, isTrue);
    // Campaigns, their numbers and the test push live in Push campaigns.
    expect(find.text('Send test to me'), findsNothing);
    expect(find.text('Delivery'), findsNothing);
    expect(find.textContaining('FIREBASE_CREDENTIALS'), findsNothing);

    // Nothing polls.
    await tester.pump(const Duration(seconds: 30));
    expect(adapter.requests, hasLength(1));
  });

  testWidgets('turning a reminder off saves it and shows the saved value', (
    tester,
  ) async {
    final adapter = FakeHttpAdapter({
      _get: _reply(_config()),
      _patch: _reply(_config(streak: false)),
    });
    await _pump(tester, adapter);

    await tester.tap(find.text('Keep the streak'));
    await _settle(tester);

    expect(_patches(adapter), [
      {
        'rules': {
          'STREAK_RESCUE': {'enabled': false},
        },
      },
    ]);
    expect(find.text('Settings updated'), findsOneWidget);
    expect(_switch(tester, 'Keep the streak').value, isFalse);
    // The reply is the saved settings: no second load.
    expect(_gets(adapter), 1);
  });

  testWidgets('an activity push is turned off by its type', (tester) async {
    final adapter = FakeHttpAdapter({
      _get: _reply(_config()),
      _patch: _reply(_config(karma: false)),
    });
    await _pump(tester, adapter);

    await tester.tap(find.text('Karma awarded'));
    await _settle(tester);

    expect(_patches(adapter), [
      {
        'types': {'KARMA_AWARDED': false},
      },
    ]);
    expect(_switch(tester, 'Karma awarded').value, isFalse);
  });

  testWidgets('pausing all pushes asks first; resuming does not', (
    tester,
  ) async {
    var paused = false;
    final adapter = FakeHttpAdapter({
      _get: (_) => FakeResponse(200, _ok(_config(paused: paused))),
      _patch: (req) {
        final global = (req.data as Map)['global'] as Map;
        paused = global['kill_switch'] as bool;
        return FakeResponse(200, _ok(_config(paused: paused)));
      },
    });
    await _pump(tester, adapter);

    await tester.tap(find.text('Pause all pushes'));
    await _settle(tester);
    expect(find.text('Pause all pushes?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await _settle(tester);
    expect(_patches(adapter), isEmpty);
    expect(_switch(tester, 'Pause all pushes').value, isFalse);

    await tester.tap(find.text('Pause all pushes'));
    await _settle(tester);
    await tester.tap(find.text('Pause pushes'));
    await _settle(tester);
    expect(_patches(adapter), [
      {
        'global': {'kill_switch': true},
      },
    ]);
    expect(_switch(tester, 'Pause all pushes').value, isTrue);

    await tester.tap(find.text('Pause all pushes'));
    await _settle(tester);
    expect(find.text('Pause all pushes?'), findsNothing);
    expect(_patches(adapter).last, {
      'global': {'kill_switch': false},
    });
    expect(_switch(tester, 'Pause all pushes').value, isFalse);
  });

  testWidgets('a failed save keeps the settings and says why', (tester) async {
    final adapter = FakeHttpAdapter({
      _get: _reply(_config()),
      _patch: (_) => FakeResponse(400, _failure('Unknown rule: STREAK.')),
    });
    await _pump(tester, adapter);

    await tester.tap(find.text('Keep the streak'));
    await _settle(tester);

    expect(find.text('Unknown rule: STREAK.'), findsOneWidget);
    expect(_switch(tester, 'Keep the streak').value, isTrue);
    expect(_switch(tester, 'Keep the streak').onChanged, isNotNull);
  });

  testWidgets('while a save is on its way the switches wait', (tester) async {
    final release = Completer<void>();
    final adapter = FakeHttpAdapter({
      _get: _reply(_config()),
      _patch: _reply(_config(streak: false)),
    })..holds[_patch] = release.future;
    await _pump(tester, adapter);

    await tester.tap(find.text('Keep the streak'));
    await _settle(tester, 2);
    final tiles = tester.widgetList<MuSwitchTile>(find.byType(MuSwitchTile));
    expect(tiles, isNotEmpty);
    expect(tiles.where((t) => t.onChanged != null), isEmpty);

    release.complete();
    await _settle(tester);
    expect(_switch(tester, 'Come back').onChanged, isNotNull);
  });

  testWidgets('a save left running still holds the switches when the screen '
      'opens again', (tester) async {
    final release = Completer<void>();
    final adapter = FakeHttpAdapter({
      _get: _reply(_config()),
      _patch: _reply(_config(streak: false)),
    })..holds[_patch] = release.future;
    FlavorConfig.initialize(Flavor.dev);
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: RoutePaths.adminPushSettings,
      routes: [
        GoRoute(path: RoutePaths.admin, builder: (_, __) => const Text('home')),
        GoRoute(
          path: RoutePaths.adminPushSettings,
          builder: (_, __) => const PushSettingsScreen(),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 7200);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await _settle(tester);

    await tester.tap(find.text('Keep the streak'));
    await _settle(tester, 2);
    router.go(RoutePaths.admin);
    await _settle(tester);
    router.go(RoutePaths.adminPushSettings);
    await _settle(tester);
    expect(_switch(tester, 'Come back').onChanged, isNull);

    release.complete();
    await _settle(tester);
    expect(_switch(tester, 'Come back').onChanged, isNotNull);
    expect(_switch(tester, 'Keep the streak').value, isFalse);
  });

  test('saves go one at a time, each on top of the one before', () async {
    FlavorConfig.initialize(Flavor.dev);
    final release = Completer<void>();
    var calls = 0;
    final adapter = FakeHttpAdapter({
      _get: _reply(_config()),
      _patch: (_) => FakeResponse(
        200,
        _ok(
          ++calls == 1
              ? _config(streak: false)
              : _config(streak: false, karma: false),
        ),
      ),
    })..holds[_patch] = release.future;
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(container.dispose);
    final sub = container.listen(pushSettingsControllerProvider, (_, __) {});
    addTearDown(sub.close);
    await container.read(pushSettingsControllerProvider.future);
    final notifier = container.read(pushSettingsControllerProvider.notifier);

    final first = notifier.save({
      'rules': {
        'STREAK_RESCUE': {'enabled': false},
      },
    });
    final second = notifier.save({
      'types': {'KARMA_AWARDED': false},
    });
    await pumpEventQueue();
    // The second waits for the first's answer.
    expect(_patches(adapter), hasLength(1));
    expect(container.read(pushSettingsSavesProvider), 2);

    release.complete();
    await (first, second).wait;
    expect(_patches(adapter), hasLength(2));
    final config = container.read(pushSettingsControllerProvider).requireValue;
    expect(config.types['KARMA_AWARDED'], isFalse);
    expect(container.read(pushSettingsSavesProvider), 0);
  });

  testWidgets('says when the server cannot send pushes', (tester) async {
    final adapter = FakeHttpAdapter({_get: _reply(_config(configured: false))});
    await _pump(tester, adapter);

    expect(
      find.text(
        "Nothing is sent: FIREBASE_CREDENTIALS isn't set on the server.",
      ),
      findsOneWidget,
    );
  });

  testWidgets('a load failure offers Retry', (tester) async {
    var calls = 0;
    final adapter = FakeHttpAdapter({
      _get: (_) => ++calls == 1
          ? FakeResponse(500, _failure('Down.'))
          : FakeResponse(200, _ok(_config())),
    });
    await _pump(tester, adapter);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await _settle(tester);
    expect(find.text('Pause all pushes'), findsOneWidget);
  });

  group('editing the limits', () {
    Future<void> type(WidgetTester tester, String text) async {
      await tester.enterText(find.byType(TextField), text);
      await tester.pump();
    }

    Future<void> save(WidgetTester tester) async {
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await _settle(tester);
    }

    /// Picks [label] in the hour list behind [field].
    Future<void> pick(WidgetTester tester, String field, String label) async {
      await tester.tap(find.widgetWithText(MuSelectField, field));
      await _settle(tester, 12);
      await tester.tap(find.text(label).last);
      await _settle(tester, 12);
    }

    testWidgets('a count is checked against its range and saved alone', (
      tester,
    ) async {
      final adapter = FakeHttpAdapter({
        _get: _reply(_config()),
        _patch: _reply(_config(global: {'daily_cap': 8})),
      });
      await _pump(tester, adapter);

      await tester.tap(find.text('Pushes per person a day'));
      await _settle(tester, 12);
      expect(find.text('A whole number from 0 to 50.'), findsOneWidget);
      await type(tester, '51');
      await save(tester);
      expect(find.text('Use a whole number from 0 to 50.'), findsOneWidget);
      expect(_patches(adapter), isEmpty);

      await type(tester, '8');
      await save(tester);
      expect(_patches(adapter), [
        {
          'global': {'daily_cap': 8},
        },
      ]);
      expect(find.text('Settings updated'), findsOneWidget);
      expect(
        find.descendant(
          of: find.ancestor(
            of: find.text('Pushes per person a day'),
            matching: find.byType(Row),
          ),
          matching: find.text('8'),
        ),
        findsOneWidget,
      );
    });

    testWidgets("the server's range bounds a count", (tester) async {
      final adapter = FakeHttpAdapter({
        _get: _reply(
          _config(
            limits: {
              'max_per_minute': [100, 900],
            },
          ),
        ),
      });
      await _pump(tester, adapter);

      await tester.tap(find.text('Sending speed'));
      await _settle(tester, 12);
      expect(find.text('Phones a minute'), findsOneWidget);
      await type(tester, '1000');
      await save(tester);
      expect(find.text('Use a whole number from 100 to 900.'), findsOneWidget);
      expect(_patches(adapter), isEmpty);
    });

    testWidgets('saving a count unchanged sends nothing', (tester) async {
      final adapter = FakeHttpAdapter({_get: _reply(_config())});
      await _pump(tester, adapter);

      await tester.tap(find.text('Reminders per person a day'));
      await _settle(tester, 12);
      await save(tester);
      expect(find.text('Reminders a day'), findsNothing);
      expect(_patches(adapter), isEmpty);
    });

    testWidgets('quiet hours need two different hours; only the change is '
        'sent', (tester) async {
      final adapter = FakeHttpAdapter({
        _get: _reply(_config()),
        _patch: _reply(_config(global: {'default_quiet_end': 7})),
      });
      await _pump(tester, adapter);

      await tester.tap(find.text('Default quiet hours'));
      await _settle(tester, 12);
      expect(
        find.textContaining('notification time zone (Asia/Kolkata'),
        findsWidgets,
      );
      await pick(tester, 'Until', '10:00\u00A0PM');
      await save(tester);
      expect(find.text('Pick different start and end hours.'), findsOneWidget);
      expect(_patches(adapter), isEmpty);

      await pick(tester, 'Until', '7:00\u00A0AM');
      expect(find.text('Pick different start and end hours.'), findsNothing);
      await save(tester);
      expect(_patches(adapter), [
        {
          'global': {'default_quiet_end': 7},
        },
      ]);
      expect(find.text('10:00\u00A0PM – 7:00\u00A0AM'), findsOneWidget);
    });

    testWidgets(
      'the reminder window ends after it starts, at midnight latest',
      (tester) async {
        final adapter = FakeHttpAdapter({
          _get: _reply(_config()),
          _patch: _reply(_config(global: {'nudge_window_end': 24})),
        });
        await _pump(tester, adapter);

        await tester.tap(find.text('Reminder window'));
        await _settle(tester, 12);
        await pick(tester, 'Until', '9:00\u00A0AM');
        await save(tester);
        expect(
          find.text('The reminder window must end after it starts.'),
          findsOneWidget,
        );
        expect(_patches(adapter), isEmpty);

        // 24 is the end of the day.
        await pick(tester, 'Until', '12:00\u00A0AM');
        await save(tester);
        expect(_patches(adapter), [
          {
            'global': {'nudge_window_end': 24},
          },
        ]);
      },
    );

    testWidgets('while a save is on its way no limit opens', (tester) async {
      final release = Completer<void>();
      final adapter = FakeHttpAdapter({
        _get: _reply(_config()),
        _patch: _reply(_config(streak: false)),
      })..holds[_patch] = release.future;
      await _pump(tester, adapter);

      await tester.tap(find.text('Keep the streak'));
      await _settle(tester, 2);
      await tester.tap(find.text('Sending speed'));
      await _settle(tester, 12);
      expect(find.text('Phones a minute'), findsNothing);

      release.complete();
      await _settle(tester);
      await tester.tap(find.text('Sending speed'));
      await _settle(tester, 12);
      expect(find.text('Phones a minute'), findsOneWidget);
    });
  });

  testWidgets('reminders say what they do from their own settings', (
    tester,
  ) async {
    final adapter = FakeHttpAdapter({_get: _reply(_config())});
    await _pump(tester, adapter);

    expect(
      find.text('1–2 hours before a meeting of the person’s circle.'),
      findsOneWidget,
    );
    expect(
      find.text(
        'Between 6:00\u00A0PM and 8:00\u00A0PM, when a 2+ day karma streak '
        'would break today.',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'After 3, 7, 14 and 30 days away, with what’s new in their groups.',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'Quiet hours and the reminder window are in each person’s '
        'notification time zone (Asia/Kolkata by default).',
      ),
      findsOneWidget,
    );
  });

  group('pushRuleAbout', () {
    PushRuleConfig rule(String key, Map<String, Object?> values) =>
        PushRuleConfig(
          key: key,
          enabled: true,
          weight: 0,
          urgent: false,
          values: values,
        );

    test('reads each rule from its values', () {
      expect(
        pushRuleAbout(
          rule('MEETING_SOON', {
            'lead_minutes_min': 45,
            'lead_minutes_max': 90,
          }),
        ),
        '45–90 minutes before a meeting of the person’s circle.',
      );
      expect(
        pushRuleAbout(
          rule('MEETING_SOON', {
            'lead_minutes_min': 60,
            'lead_minutes_max': 60,
          }),
        ),
        '1 hour before a meeting of the person’s circle.',
      );
      expect(
        pushRuleAbout(rule('EVENT_SOON', {'lead_hours': 24})),
        'Up to 24 hours before an event they marked interested.',
      );
      expect(
        pushRuleAbout(
          rule('COMEBACK', {
            'tiers_days': [5],
          }),
        ),
        'After 5 days away, with what’s new in their groups.',
      );
    });

    test('says nothing it cannot back with a value', () {
      expect(pushRuleAbout(rule('EVENT_SOON', const {})), isNull);
      expect(
        pushRuleAbout(rule('STREAK_RESCUE', {'local_hour_start': 18})),
        isNull,
      );
      expect(pushRuleAbout(rule('COMEBACK', {'tiers_days': <int>[]})), isNull);
      expect(pushRuleAbout(rule('NEW_RULE', {'lead_hours': 2})), isNull);
    });
  });

  group('parsePushAdminConfig', () {
    test("reads the server's ranges, and knows them without", () {
      final config = parsePushAdminConfig(
        _config(
          limits: {
            'daily_cap': [0, 20],
            // Malformed: the known range stays.
            'max_per_minute': 'fast',
          },
        ),
      );
      expect(config.limits['daily_cap'], (min: 0, max: 20));
      expect(config.limits['max_per_minute'], (min: 60, max: 60000));
      expect(parsePushAdminConfig(_config()).limits['nudge_window_end'], (
        min: 1,
        max: 24,
      ));
    });

    test("keeps each rule's own settings, not its copy", () {
      final config = parsePushAdminConfig(_config());
      final comeback = config.rules.firstWhere((r) => r.key == 'COMEBACK');
      expect(comeback.values['tiers_days'], [3, 7, 14, 30]);
      expect(comeback.values.containsKey('variants'), isFalse);
    });
  });
}
