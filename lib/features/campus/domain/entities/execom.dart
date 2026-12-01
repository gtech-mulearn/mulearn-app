import 'package:freezed_annotation/freezed_annotation.dart';

part 'execom.freezed.dart';

/// One execom role held by a current student of the campus
/// (`campus/execom/`, `ExecomMemberSerializer`). [id] is the role link,
/// which removing it takes; [igName] is set for an IG chapter lead or
/// co-lead role.
@freezed
abstract class ExecomMember with _$ExecomMember {
  const factory ExecomMember({
    required String id,
    required String userId,
    required String fullName,
    required String muid,
    required String roleTitle,
    String? igName,
  }) = _ExecomMember;
}

/// A current student who can be given an execom role
/// (`campus/execom/search/`).
@freezed
abstract class ExecomCandidate with _$ExecomCandidate {
  const factory ExecomCandidate({
    required String id,
    required String fullName,
    required String muid,
  }) = _ExecomCandidate;
}
