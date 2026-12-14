import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/interest_groups/presentation/providers/interest_groups_controller.dart';
import 'package:mulearn_app/features/interest_groups/presentation/widgets/ig_membership_action.dart';

/// Joining [name] as a slide, like submitting on a task's page: a group
/// shapes your tasks, mentors and events, so it takes a deliberate gesture.
/// A refused join (at the limit, say) slides back with the reason as a
/// toast. [onJoined] runs once it went through.
class IgJoinSlide extends ConsumerWidget {
  const IgJoinSlide({
    required this.id,
    required this.name,
    this.onJoined,
    super.key,
  });

  /// The group's id (what membership is keyed by).
  final String id;

  /// The group's name, for the toast.
  final String name;

  /// After a join that went through.
  final VoidCallback? onJoined;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Center(
    child: MuSlideToConfirm(
      label: 'Slide to join',
      confirmedLabel: 'Joined',
      onConfirmed: () async {
        // A join is already on its way (this slide may be a rebuilt copy of
        // the one that sent it): don't send another.
        if (ref
            .read(interestGroupMembershipControllerProvider.notifier)
            .isInFlight()) {
          throw const MuSlideNotConfirmed();
        }
        final joined = await toggleIgMembership(
          context,
          ref,
          id: id,
          name: name,
          join: true,
        );
        if (!joined) throw const MuSlideNotConfirmed();
        onJoined?.call();
      },
    ),
  );
}

/// The sheet a group's sticker opens to join it: what joining means and the
/// slide. Closes once joined.
Future<void> showIgJoinSheet(
  BuildContext context, {
  required String id,
  required String name,
}) => showMuSheet<void>(
  context,
  builder: (sheet) {
    final mu = sheet.mu;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Join $name', style: mu.text.title2),
        const SizedBox(height: MuSpacing.space2),
        Text(
          'Its tasks, mentors and events start showing up for you. You can leave any time.',
          style: mu.text.body.copyWith(color: mu.colors.ink2),
        ),
        const SizedBox(height: MuSpacing.space5),
        IgJoinSlide(
          id: id,
          name: name,
          // Only if the sheet is still on top: one already being dismissed
          // would otherwise take the page under it along.
          onJoined: () {
            if (ModalRoute.of(sheet)?.isCurrent ?? false) {
              Navigator.of(sheet).pop();
            }
          },
        ),
      ],
    );
  },
);
