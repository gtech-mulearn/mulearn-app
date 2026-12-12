import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/edit_profile_sheet.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';
import '../../support/focus_rings.dart';

const _editable = '/api/v1/dashboard/profile/';
const _changeCollege = '/api/v1/dashboard/college/change-college/';
const _schools = '/api/v1/register/schools/list/';
const _userProfile = '/api/v1/dashboard/profile/user-profile/';

Map<String, dynamic> _ok(Object response) => {
  'hasError': false,
  'statusCode': 200,
  'message': {'general': <String>[]},
  'response': response,
};

/// Someone who signed up at a company, community or school has no college,
/// and can add one from Edit profile later (#204). The picker lists colleges
/// only, since change-college refuses anything else, and the college and
/// department save together.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_editable': (_) => FakeResponse(
        200,
        _ok({
          'full_name': 'Asha',
          'email': 'asha@example.com',
          'mobile': null,
          'gender': null,
          'dob': null,
          'communities': <String>[],
          'district': null,
          'department': null,
        }),
      ),
      'PATCH $_editable': (_) => FakeResponse(200, _ok(<String, dynamic>{})),
      'GET /api/v1/register/country/list/': (_) => FakeResponse(
        200,
        _ok({
          'countries': [
            {'id': 'in', 'name': 'India'},
          ],
        }),
      ),
      'POST /api/v1/register/state/list/': (_) => FakeResponse(
        200,
        _ok({
          'states': [
            {'id': 'kl', 'name': 'Kerala'},
          ],
        }),
      ),
      'POST /api/v1/register/district/list/': (_) => FakeResponse(
        200,
        _ok({
          'districts': [
            {'id': 'tvm', 'name': 'Thiruvananthapuram'},
          ],
        }),
      ),
      'POST /api/v1/register/college/list/': (_) => FakeResponse(
        200,
        _ok({
          'colleges': [
            {'id': 'cet', 'title': 'College of Engineering Trivandrum'},
          ],
          'departments': [
            {'id': 'me', 'title': 'Mechanical'},
          ],
        }),
      ),
      'POST $_schools': (_) => FakeResponse(
        200,
        _ok({
          'schools': [
            {'id': 's1', 'title': 'Govt HSS Pattom'},
          ],
        }),
      ),
      'PATCH $_changeCollege': (_) =>
          FakeResponse(200, _ok(<String, dynamic>{})),
      'GET $_userProfile': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
    });
  });

  Future<ProviderContainer> pump(
    WidgetTester tester, {
    String? collegeCode,
  }) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    tester.view.physicalSize = const Size(1170, 7500);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final profile = UserProfile(
      id: 'u1',
      fullName: 'Asha',
      muid: 'asha@mulearn',
      karma: 10,
      isPublic: true,
      joined: '2025-01-01',
      collegeCode: collegeCode,
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => EditProfileSheet.show(context, profile),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    return container;
  }

  Finder field(String label) => find.widgetWithText(MuSelectField, label);

  /// Opens the empty [label] picker.
  Future<void> open(WidgetTester tester, String label) async {
    await tester.ensureVisible(field(label));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: field(label), matching: find.text('Select')),
    );
    await tester.pumpAndSettle();
  }

  Future<void> pick(WidgetTester tester, String label, String option) async {
    await open(tester, label);
    await tester.tap(find.text(option).last);
    await tester.pumpAndSettle();
  }

  Future<void> pickDistrict(WidgetTester tester) async {
    await pick(tester, 'Country', 'India');
    await pick(tester, 'State', 'Kerala');
    await pick(tester, 'District', 'Thiruvananthapuram');
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
  }

  testWidgets('someone with no college adds one, from colleges only', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Not added'), findsOneWidget);
    expect(find.textContaining('Studying at a college'), findsOneWidget);
    expect(find.textContaining('Moved?'), findsNothing);

    await pickDistrict(tester);
    await open(tester, 'College');
    expect(find.text('Govt HSS Pattom'), findsNothing);
    await tester.tap(find.text('College of Engineering Trivandrum').last);
    await tester.pumpAndSettle();
    expect(adapter.requests.where((r) => r.uri.path == _schools), isEmpty);

    await pick(tester, 'Department', 'Mechanical');
    await save(tester);

    final change = adapter.requests.singleWhere(
      (RequestOptions r) => r.uri.path == _changeCollege,
    );
    expect(change.data, {'org_id': 'cet', 'department_id': 'me'});
    expect(find.text('Profile saved'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5)); // the toast leaves
  });

  testWidgets('a college without its department is asked for, not dropped', (
    tester,
  ) async {
    await pump(tester);
    await pickDistrict(tester);
    await pick(tester, 'College', 'College of Engineering Trivandrum');
    await save(tester);

    const missing = 'Pick your department to save the college.';
    expect(find.text(missing), findsNWidgets(2)); // the field and a toast
    expect(adapter.requests.where((r) => r.method == 'PATCH'), isEmpty);

    await pick(tester, 'Department', 'Mechanical');
    expect(
      find.descendant(of: field('Department'), matching: find.text(missing)),
      findsNothing,
    );
    await tester.pump(const Duration(seconds: 7)); // the toast leaves
  });

  testWidgets('a half pick can be dropped, and the rest still saves', (
    tester,
  ) async {
    await pump(tester);
    await pickDistrict(tester);
    await pick(tester, 'College', 'College of Engineering Trivandrum');
    await save(tester);
    const missing = 'Pick your department to save the college.';
    final onField = find.descendant(
      of: field('Department'),
      matching: find.text(missing),
    );
    expect(onField, findsOneWidget);
    await tester.pump(const Duration(seconds: 7)); // the toast times out
    await tester.pumpAndSettle(); // and slides away

    final drop = find.widgetWithText(MuButton, "Don't add a college");
    await tester.ensureVisible(drop);
    await tester.tap(drop);
    await tester.pumpAndSettle();
    expect(onField, findsNothing);
    expect(drop, findsNothing);
    expect(
      find.descendant(of: field('College'), matching: find.text('Select')),
      findsOneWidget,
    );

    await save(tester);
    expect(
      adapter.requests.where((r) => r.method == 'PATCH').map((r) => r.uri.path),
      [_editable],
    );
    expect(find.text('Profile saved'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5)); // the toast leaves
  });

  testWidgets('it sends the pair Save checked, with the pickers locked', (
    tester,
  ) async {
    await pump(tester);
    await pickDistrict(tester);
    await pick(tester, 'College', 'College of Engineering Trivandrum');
    await pick(tester, 'Department', 'Mechanical');

    final release = Completer<void>();
    adapter.holds['PATCH $_editable'] = release.future;
    await tester.tap(find.text('Save'));
    await tester.pump();
    for (final label in [
      'Country',
      'State',
      'District',
      'College',
      'Department',
    ]) {
      expect(
        tester.widget<MuSelectField>(field(label)).enabled,
        isFalse,
        reason: label,
      );
    }
    expect(
      tester
          .widget<MuButton>(
            find.widgetWithText(MuButton, "Don't add a college"),
          )
          .onPressed,
      isNull,
    );

    release.complete();
    await tester.pumpAndSettle();
    final change = adapter.requests.singleWhere(
      (RequestOptions r) => r.uri.path == _changeCollege,
    );
    expect(change.data, {'org_id': 'cet', 'department_id': 'me'});
    await tester.pump(const Duration(seconds: 5)); // the toast leaves
  });

  testWidgets('a refused college says the rest saved, and closes', (
    tester,
  ) async {
    adapter.routes['PATCH $_changeCollege'] = (_) => const FakeResponse(400, {
      'hasError': true,
      'statusCode': 400,
      'message': {
        'general': ['Invalid organization ID provided'],
      },
      'response': <String, dynamic>{},
    });
    await pump(tester);
    await pickDistrict(tester);
    await pick(tester, 'College', 'College of Engineering Trivandrum');
    await pick(tester, 'Department', 'Mechanical');
    await save(tester);

    expect(
      adapter.requests.where((r) => r.method == 'PATCH').map((r) => r.uri.path),
      [_editable, _changeCollege],
    );
    expect(
      find.text(
        "Your details are saved, but the college wasn't added: "
        'Invalid organization ID provided',
      ),
      findsOneWidget,
    );
    expect(find.text('Profile saved'), findsNothing);
    // Closed, so trying again starts from what's saved, not from this form.
    expect(find.text('Edit profile'), findsNothing);
    await tester.pump(const Duration(seconds: 7)); // the toast leaves
  });

  testWidgets('a college change that may have landed says so, and the '
      'profile is fetched again', (tester) async {
    adapter.routes['PATCH $_changeCollege'] = (_) =>
        const FakeResponse(504, 'Gateway Timeout');
    final container = await pump(tester);
    container.listen(myProfilePayloadProvider, (_, _) {});
    await pickDistrict(tester);
    await pick(tester, 'College', 'College of Engineering Trivandrum');
    await pick(tester, 'Department', 'Mechanical');
    await save(tester);

    expect(
      find.text(
        'Your details are saved, but the college may not have been added. '
        'Check your profile before trying again.',
      ),
      findsOneWidget,
    );
    expect(find.text('Edit profile'), findsNothing);
    final paths = [for (final r in adapter.requests) r.uri.path];
    expect(
      paths.sublist(paths.lastIndexOf(_changeCollege)),
      contains(_userProfile),
      reason: 'the profile shows whether the college landed',
    );
    await tester.pump(const Duration(seconds: 7)); // the toast leaves
  });

  testWidgets('the date of birth opens its picker from the keyboard', (
    tester,
  ) async {
    keyboardHighlights();
    await pump(tester);

    Focus.of(tester.element(find.text('Date of birth'))).requestFocus();
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<MuFieldChrome>(
            find.widgetWithText(MuFieldChrome, 'Date of birth'),
          )
          .focused,
      isTrue,
      reason: 'framed like a focused field',
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Select date'), findsOneWidget);
  });

  testWidgets('someone with a college sees it and can move', (tester) async {
    await pump(tester, collegeCode: 'CET');

    expect(find.text('Now: CET'), findsOneWidget);
    expect(find.textContaining('Moved?'), findsOneWidget);
    expect(find.text('Not added'), findsNothing);
  });
}
