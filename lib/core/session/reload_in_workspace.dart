import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/utils/india_today.dart';

/// Runs [reload], for a pull or a Retry on a page of a role's workspace. When
/// the server refuses because the role was taken away, the account's roles
/// are loaded again, too, and `WorkspaceGate` closes the workspace.
Future<void> reloadInWorkspace(
  WidgetRef ref,
  Future<void> Function() reload,
) async {
  // Another day can have begun while the page was open.
  ref.invalidate(indiaTodayProvider);
  try {
    await reload();
  } on ApiException catch (e) {
    if (e.kind == ApiErrorKind.forbidden && ref.context.mounted) {
      invalidateSessionState(ref.invalidate);
      ref.invalidate(myProfilePayloadProvider);
    }
    rethrow;
  }
}
