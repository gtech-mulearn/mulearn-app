import 'package:dio/dio.dart';
import 'package:mulearn_app/core/interest_groups/ig_limit.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'my_interest_groups.g.dart';

/// A group the signed-in user has joined as a learner.
typedef MyInterestGroup = ({String id, String name});

/// The groups the user has joined, as the join cap counts them
/// (`GET profile/ig-edit/`, every active learner link).
///
/// `user-profile`'s `interest_groups` is not enough: it leaves out a joined
/// group that has no level record, so the app showed "Join" to someone
/// already at the cap and the server refused. It is only the fallback when
/// this request fails.
///
/// Watches the shared profile, so a join, a leave, a refresh or signing out
/// reloads it.
@Riverpod(retry: noRetry)
Future<List<MyInterestGroup>> myInterestGroups(Ref ref) async {
  final dio = ref.watch(dioProvider);
  final profile = await ref.watch(myProfilePayloadProvider.future);
  try {
    final response = await dio.get<dynamic>(ApiPaths.editInterestGroups);
    return _groups(ApiEnvelope.unwrapList(response));
  } on Object catch (e, st) {
    appLogger.w(
      'Could not load joined groups; using the profile',
      error: e,
      stackTrace: st,
    );
    return _groups(profile['interest_groups'] as List<dynamic>? ?? const []);
  }
}

/// How many groups the user is in, and how many they may be in.
typedef IgStanding = ({int joined, IgAllowance allowance});

/// How things stand on the server right now, or null when it can't be asked.
/// It leaves the shared profile alone, so failing here doesn't turn other
/// screens into error states.
Future<IgStanding?> fetchIgStanding(Dio dio) async {
  try {
    final [profile, groups] = await Future.wait([
      dio.get<dynamic>(ApiPaths.userProfile),
      dio.get<dynamic>(ApiPaths.editInterestGroups),
    ]);
    return (
      joined: _groups(ApiEnvelope.unwrapList(groups)).length,
      allowance: igAllowance(ApiEnvelope.unwrapObject(profile)),
    );
  } on Object catch (e, st) {
    appLogger.w('Could not check the group limit', error: e, stackTrace: st);
    return null;
  }
}

/// How many groups the signed-in user may be in, as the server says.
@Riverpod(retry: noRetry)
Future<IgAllowance> myIgAllowance(Ref ref) async =>
    igAllowance(await ref.watch(myProfilePayloadProvider.future));

/// One entry per group id, in the server's order.
List<MyInterestGroup> _groups(List<dynamic> rows) {
  final byId = <String, MyInterestGroup>{
    for (final row in rows.whereType<Map<String, dynamic>>())
      if (row['id'] case final String id)
        id: (id: id, name: row['name'] as String? ?? ''),
  };
  return byId.values.toList();
}
