import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

void main() {
  test('loadFixture returns the recorded response envelope', () {
    final body = loadFixture('serializer/example');

    expect(body['hasError'], isFalse);
    expect(body['response'], isA<Map<String, dynamic>>());
  });

  test('loadFixture fails loudly for a missing fixture', () {
    expect(() => loadFixture('serializer/does-not-exist'), throwsStateError);
  });

  test('withRolesVerified sets, adds and leaves rows, on a copy', () {
    final body = {
      'hasError': false,
      'response': {
        'full_name': 'Asha',
        'role_verification': [
          {'role': 'Mentor', 'is_verified': false},
          {'role': 'Student', 'is_verified': true},
        ],
      },
    };

    final out = withRolesVerified(body, {'Mentor': true, 'Enabler': false});

    expect((out['response'] as Map)['role_verification'], [
      {'role': 'Mentor', 'is_verified': true},
      {'role': 'Student', 'is_verified': true},
      {'role': 'Enabler', 'is_verified': false},
    ]);
    expect((out['response'] as Map)['full_name'], 'Asha');
    expect(((body['response']! as Map)['role_verification'] as List).first, {
      'role': 'Mentor',
      'is_verified': false,
    }, reason: 'the recorded fixture is not changed');
    expect(
      withRolesVerified(
        {'response': <String, dynamic>{}},
        {'Mentor': true},
      )['response'],
      {
        'role_verification': [
          {'role': 'Mentor', 'is_verified': true},
        ],
      },
      reason: 'a profile without rows gets one',
    );
  });
}
