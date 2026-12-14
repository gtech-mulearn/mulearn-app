import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/interest_groups/presentation/providers/interest_groups_controller.dart';

/// Joins or leaves [name] (id [id]) from anywhere it is offered: confirms a
/// leave (you lose its tasks and events), then reports the outcome as a toast,
/// including why a join isn't possible. True when it happened.
///
/// One change at a time, from any screen: while one is on its way (even
/// from a sheet already closed, or a slide rebuilt since), this sends
/// nothing and returns false.
Future<bool> toggleIgMembership(
  BuildContext context,
  WidgetRef ref, {
  required String id,
  required String name,
  required bool join,
}) async {
  InterestGroupMembershipController membership() =>
      ref.read(interestGroupMembershipControllerProvider.notifier);
  if (membership().isInFlight()) return false;
  // Joined since this was offered (from a sheet opened before an earlier
  // join landed, say): nothing to send, and it did happen.
  if (join &&
      (ref.read(myInterestGroupIdsProvider).value ?? const []).contains(id)) {
    return true;
  }
  if (!join) {
    final confirmed = await showMuConfirm(
      context,
      title: 'Leave $name?',
      body:
          "You'll stop seeing its tasks and events. You can join again later.",
      confirmLabel: 'Leave',
      destructive: true,
    );
    if (!confirmed || !context.mounted || membership().isInFlight()) {
      return false;
    }
  }
  await membership().toggle(id, join: join);
  // The screen is gone: no one is waiting for the answer.
  if (!context.mounted) return false;
  final error = ref.read(interestGroupMembershipControllerProvider).error;
  MuToast.show(
    context,
    message: error != null
        ? ApiException.messageFor(error)
        : (join ? 'You joined $name' : 'You left $name'),
    type: error != null ? MuToastType.error : MuToastType.success,
  );
  return error == null;
}
