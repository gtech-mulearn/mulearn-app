import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/app_update/app_update_controller.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Wraps the whole app (above the router). Below the minimum version the
/// app is replaced by [UpdateRequiredScreen]; when a newer version is out, a
/// bar sits above every screen. The app below keeps its place in the tree,
/// so showing or hiding the bar never resets navigation.
class UpdateGate extends ConsumerStatefulWidget {
  const UpdateGate({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<UpdateGate> createState() => _UpdateGateState();
}

class _UpdateGateState extends ConsumerState<UpdateGate> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Back from the store (or a long break): check again.
    _lifecycle = AppLifecycleListener(
      onResume: () =>
          unawaited(ref.read(appUpdateControllerProvider.notifier).recheck()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final update =
        ref.watch(appUpdateControllerProvider).value ?? AppUpdateState.none;
    if (update.required) return const UpdateRequiredScreen();
    final bar = update.available || update.readyToInstall;
    return Column(
      children: [
        if (bar) _UpdateBar(update: update),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: bar,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}

/// "A new version of μLearn is out", above every screen.
class _UpdateBar extends ConsumerWidget {
  const _UpdateBar({required this.update});

  final AppUpdateState update;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    final controller = ref.read(appUpdateControllerProvider.notifier);
    final ready = update.readyToInstall;
    return Material(
      color: c.cobaltTint,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            MuSpacing.space4,
            MuSpacing.space2,
            MuSpacing.space1,
            MuSpacing.space2,
          ),
          child: Row(
            children: [
              Icon(LucideIcons.download, size: 18, color: c.cobaltText),
              const SizedBox(width: MuSpacing.space3),
              Expanded(
                child: Text(
                  ready
                      ? 'The update is ready. Restart to finish.'
                      : 'A new version of μLearn is out.',
                  style: mu.text.bodyStrong.copyWith(color: c.cobaltText),
                ),
              ),
              const SizedBox(width: MuSpacing.space2),
              MuButton(
                label: ready ? 'Restart' : 'Update',
                size: MuButtonSize.small,
                loading: update.downloading,
                loadingLabel: 'Downloading',
                onPressed: () => unawaited(
                  ready ? controller.install() : controller.startUpdate(),
                ),
              ),
              if (!ready)
                Semantics(
                  button: true,
                  label: 'Dismiss',
                  excludeSemantics: true,
                  child: InkResponse(
                    onTap: () => unawaited(controller.dismiss()),
                    radius: 22,
                    child: Padding(
                      padding: const EdgeInsets.all(MuSpacing.space3),
                      child: Icon(LucideIcons.x, size: 18, color: c.ink2),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Below the minimum version: the app can't be used until it is updated.
class UpdateRequiredScreen extends ConsumerWidget {
  const UpdateRequiredScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final c = mu.colors;
    return Material(
      color: c.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(MuSpacing.space5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(LucideIcons.download, size: 40, color: c.cobalt),
              const SizedBox(height: MuSpacing.space4),
              Text(
                'Update μLearn to continue',
                textAlign: TextAlign.center,
                style: mu.text.title2,
              ),
              const SizedBox(height: MuSpacing.space2),
              Text(
                'This version no longer works. Update to keep learning; '
                "you'll stay signed in.",
                textAlign: TextAlign.center,
                style: mu.text.body.copyWith(color: c.ink2),
              ),
              const SizedBox(height: MuSpacing.space5),
              MuButton(
                label: 'Update',
                block: true,
                onPressed: () => unawaited(
                  ref.read(appUpdateControllerProvider.notifier).startUpdate(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
