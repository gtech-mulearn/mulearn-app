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
    // The same margins as MuSheetBody, the app's other sheets.
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        0,
        MuSpacing.space5,
        MuSpacing.space6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text('Join $name', style: mu.text.title2),
          ),
          const SizedBox(height: MuSpacing.space2),
          Text(
            'Its tasks, mentors and events start showing up for you. You can leave any time.',
            style: mu.text.body.copyWith(color: mu.colors.ink2),
          ),
          const SizedBox(height: MuSpacing.space5),
          // Opened before an earlier join of this group landed: say so rather
          // than offer a slide that would join again. Every slide still goes
          // to the server; nothing is taken as done from what the app knows.
          // While a join is on its way the slide stays, even if the groups
          // refresh first: it reports the outcome and closes the sheet.
          // (Watching the controller rebuilds this once that join settles.)
          Consumer(
            builder: (_, ref, slide) {
              ref.watch(interestGroupMembershipControllerProvider);
              final joined =
                  (ref.watch(myInterestGroupIdsProvider).value ?? const [])
                      .contains(id);
              final busy = ref
                  .read(interestGroupMembershipControllerProvider.notifier)
                  .isInFlight();
              return joined && !busy
                  ? Text(
                      "You're in $name.",
                      textAlign: TextAlign.center,
                      style: mu.text.body,
                    )
                  : slide!;
            },
            child: IgJoinSlide(
              id: id,
              name: name,
              // Only if the sheet is still open and on top: one already being
              // dismissed would otherwise take the page under it along.
              onJoined: () {
                if (sheet.mounted &&
                    (ModalRoute.of(sheet)?.isCurrent ?? false)) {
                  Navigator.of(sheet).pop();
                }
              },
            ),
          ),
        ],
      ),
    );
  },
);
