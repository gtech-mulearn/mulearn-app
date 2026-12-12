import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/admin_interest_groups/data/admin_interest_groups_data.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/interest_group_changes.dart';

/// An edit sends only what changed, under the backend's names, so the
/// partial PUT never blanks a field the form didn't touch.
void main() {
  const original = AdminInterestGroup(
    id: 'ig-1',
    name: 'Web Development',
    code: 'WEB',
    category: 'coder',
    status: IgStatus.active,
    about: 'Build for the web.',
    resource: 'https://mulearn.org/web',
  );

  InterestGroupChanges diff({
    String name = 'Web Development',
    String code = 'WEB',
    String category = 'coder',
    String about = 'Build for the web.',
    String resource = 'https://mulearn.org/web',
    String officeHours = '',
  }) => InterestGroupChanges.diff(
    original,
    name: name,
    code: code,
    category: category,
    about: about,
    resource: resource,
    officeHours: officeHours,
  );

  Map<String, Object?> body(InterestGroupChanges changes) =>
      AdminInterestGroupsRepositoryImpl.body(changes);

  test('an untouched form changes nothing', () {
    expect(diff().isEmpty, isTrue);
    expect(body(diff()), isEmpty);
  });

  test('spaces at the ends are not a change', () {
    expect(
      diff(name: '  Web Development ', about: 'Build for the web. ').isEmpty,
      isTrue,
    );
  });

  test('each changed field goes out alone, trimmed', () {
    expect(body(diff(name: ' Web Dev ')), {'name': 'Web Dev'});
    expect(body(diff(code: 'WD')), {'code': 'WD'});
    expect(body(diff(category: 'maker')), {'category': 'maker'});
    expect(body(diff(officeHours: 'Sat 10 AM')), {'office_hours': 'Sat 10 AM'});
  });

  test('a cleared text field is sent as null', () {
    expect(body(diff(about: '', resource: ' ')), {
      'about': null,
      'resource': null,
    });
  });

  test('a status is parsed and unknown ones read as inactive', () {
    expect(IgStatus.parse('Active'), IgStatus.active);
    expect(IgStatus.parse('requested'), IgStatus.requested);
    expect(IgStatus.parse(null), IgStatus.inactive);
    expect(IgStatus.requested.canToggle, isFalse);
    expect(IgStatus.inactive.canToggle, isTrue);
  });
}
