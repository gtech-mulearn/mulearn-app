import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/mentor/data/dtos/mentor_scope_dto.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_scope.dart';
import 'package:mulearn_app/features/mentor/domain/mentor_abilities.dart';

import '../../support/fixtures.dart';

/// What a mentor can do follows from the scopes they hold, one or several.
void main() {
  MentorScope scope(MentorScopeType type, [String id = 's']) => MentorScope(
    type: type,
    id: id,
    name: 'Scope $id',
    metrics: const MentorScopeMetrics(),
  );
  MentorAbilities can(List<MentorScopeType> types) =>
      MentorAbilities([for (final t in types) scope(t)]);

  test('an IG Mentor proposes tasks, reviews events and creates them', () {
    final a = can([MentorScopeType.igMentor]);
    expect(a.canRequestTasks, isTrue);
    expect(a.canReviewEvents, isTrue);
    expect(a.canCreateEvents, isTrue);
    expect(a.companyScope, isNull);
  });

  test('a Campus Mentor reviews and creates events, but needs an interest '
      'group to propose tasks', () {
    final a = can([MentorScopeType.campusMentor]);
    expect(a.canRequestTasks, isFalse);
    expect(a.canReviewEvents, isTrue);
    expect(a.canCreateEvents, isTrue);
    expect(a.companyScope, isNull);
  });

  test('a Company Mentor creates events and works for the company, but '
      'reviews nothing', () {
    final a = MentorAbilities([scope(MentorScopeType.companyMentor, 'org-1')]);
    expect(a.canRequestTasks, isFalse);
    expect(a.canReviewEvents, isFalse);
    expect(a.canCreateEvents, isTrue);
    expect(a.companyScope?.id, 'org-1');
  });

  test('two tiers add up', () {
    final a = can([MentorScopeType.companyMentor, MentorScopeType.igMentor]);
    expect(a.canRequestTasks, isTrue);
    expect(a.canReviewEvents, isTrue);
    expect(a.canCreateEvents, isTrue);
    expect(a.companyScope, isNotNull);
  });

  test('no scope, or only one this version does not know, gives nothing', () {
    for (final a in [
      can([]),
      can([MentorScopeType.unknown]),
      can([MentorScopeType.global]),
    ]) {
      expect(a.canRequestTasks, isFalse);
      expect(a.canReviewEvents, isFalse);
      expect(a.canCreateEvents, isFalse);
      expect(a.companyScope, isNull);
    }
  });

  // A Campus Mentor can mentor interest groups too; the backend then lists
  // both scopes.
  test('a Campus Mentor with an interest group can propose tasks, read from '
      "the backend's own answer", () {
    final rows =
        (loadFixtureResponse('serializer/mentor_overview_campus_ig')!
                as Map)['scopes']
            as List;
    final a = MentorAbilities([
      for (final json in rows)
        MentorScopeDto.fromJson(json as Map<String, dynamic>).toDomain(),
    ]);
    expect(a.canRequestTasks, isTrue);
    expect(a.canReviewEvents, isTrue);
  });
}
