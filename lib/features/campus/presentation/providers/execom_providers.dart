import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/campus/data/campus_repository_provider.dart';
import 'package:mulearn_app/features/campus/domain/entities/execom.dart';
import 'package:mulearn_app/features/campus/domain/repositories/campus_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'execom_providers.g.dart';

/// The campus's execom, grouped by person in the order the backend sends.
@Riverpod(retry: noRetry)
Future<List<ExecomMember>> campusExecom(Ref ref) =>
    ref.watch(campusRepositoryProvider).getExecom();

@Riverpod(retry: noRetry)
Future<List<String>> execomRoles(Ref ref) =>
    ref.watch(campusRepositoryProvider).getExecomRoles();

/// Current students matching [query]; empty for a blank query (the backend
/// requires one).
@Riverpod(retry: noRetry)
Future<List<ExecomCandidate>> execomCandidates(Ref ref, String query) async {
  if (query.trim().isEmpty) return const [];
  return ref.watch(campusRepositoryProvider).searchExecom(query);
}

/// The Campus Lead's and Lead Enabler's changes to the execom. Each reloads
/// the roster afterwards, after a refusal too.
@riverpod
class ExecomActions extends _$ExecomActions {
  @override
  void build() {}

  /// Gives [muid] the role [roleTitle]. A [newRole] is first added to the
  /// role directory, as the dashboard's "create role" does.
  Future<String> add(String muid, String roleTitle, {bool newRole = false}) =>
      _run((r) async {
        if (newRole) {
          await r.createExecomRole(roleTitle);
          ref.invalidate(execomRolesProvider);
        }
        return r.addExecom(muid, roleTitle);
      });

  Future<String> remove(ExecomMember member) =>
      _run((r) => r.removeExecom(member.id));

  Future<String> _run(
    Future<String> Function(CampusRepository r) action,
  ) async {
    final link = ref.keepAlive();
    try {
      return await action(ref.read(campusRepositoryProvider));
    } finally {
      ref.invalidate(campusExecomProvider);
      link.close();
    }
  }
}
