import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/missing_item.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';

/// The page of one of the intern's records: a loader, what went wrong with a
/// Retry, "not found" with a way back, or the record, which can be pulled
/// down to load it again.
class InternItemPage<T extends Object> extends ConsumerWidget {
  const InternItemPage({
    required this.title,
    required this.item,
    required this.reload,
    required this.missingTitle,
    required this.missingText,
    required this.orGoTo,
    required this.builder,
    this.bottom,
    super.key,
  });

  /// The top bar's title.
  final String title;
  final AsyncValue<T> item;

  /// Loads the record again, and waits for it.
  final Future<void> Function() reload;

  /// Shown when the backend has no such record (any more).
  final String missingTitle;
  final String missingText;

  /// Where "Go back" leads when the page was opened by a link.
  final String orGoTo;

  /// What the page shows of the record, from top to bottom.
  final List<Widget> Function(T item) builder;

  /// The record's main action, pinned under the page.
  final Widget? Function(T item)? bottom;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> reloadPage() => reloadInWorkspace(ref, () {
      // It says whether the intern can change the record.
      ref.invalidate(internOverviewProvider);
      return reload();
    });
    // Also when it goes missing while it is on screen.
    final missing = item.isMissing;
    final shown = missing ? null : item.value;
    return MuWorkspacePage(
      title: title,
      bottom: shown == null ? null : bottom?.call(shown),
      body: missing
          ? SingleChildScrollView(
              padding: muListPadding,
              child: MuStateDisplay(
                variant: MuStateVariant.notFound,
                title: missingTitle,
                description: missingText,
                action: MuButton(
                  label: 'Go back',
                  variant: MuButtonVariant.ghost,
                  onPressed: () =>
                      context.canPop() ? context.pop() : context.go(orGoTo),
                ),
              ),
            )
          : item.showingRetry.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const Center(child: MuDotsLoader()),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => reloadPage().ignore(),
              ),
              data: (item) => MuRefresh(
                onRefresh: reloadPage,
                child: ListView(
                  padding: muListPadding,
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: builder(item),
                ),
              ),
            ),
    );
  }
}
