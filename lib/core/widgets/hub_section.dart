import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';

/// A part of a workspace's home with the first few of something: a heading
/// with the way to all of them, and what [builder] makes of [value]. Until
/// that is there it has a loader, or what went wrong with a Retry.
class HubSection<T> extends StatelessWidget {
  const HubSection(
    this.title, {
    required this.action,
    required this.onAction,
    required this.value,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final String title;

  /// Leads to all of them ("Full board"). It is always there.
  final String action;
  final VoidCallback onAction;
  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T value) builder;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    // In a list, the heading, its action and a line below would be read as
    // one otherwise.
    explicitChildNodes: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSectionEyebrow(title, action: action, onAction: onAction),
        value.when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () =>
              const SizedBox(height: 96, child: Center(child: MuDotsLoader())),
          error: (error, _) =>
              MuRetryLine(ApiException.messageFor(error), onRetry: onRetry),
          data: builder,
        ),
      ],
    ),
  );
}
