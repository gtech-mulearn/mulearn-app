import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/hides_changed.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_button.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';

/// The intern's monthly reviews: the month that can be reviewed now, or else
/// the next one, and every review that was sent, with what became of it. A
/// row opens the review, the button the form.
class InternReviewsScreen extends ConsumerStatefulWidget {
  const InternReviewsScreen({super.key});

  @override
  ConsumerState<InternReviewsScreen> createState() =>
      _InternReviewsScreenState();
}

class _InternReviewsScreenState extends ConsumerState<InternReviewsScreen>
    with
        HidesOutdated<InternReviewsScreen>,
        HidesChanged<InternReviewsScreen>,
        OpensRows<InternReviewsScreen> {
  ReviewActions get _reviews => ref.read(reviewActionsProvider.notifier);

  @override
  List<Shown> get changing => [
    internReviewsControllerProvider,
    reviewMonthProvider,
  ];

  Future<void> _reload() => reloadInWorkspace(ref, () {
    _reviews.reload();
    invalidateWhyReadOnly(ref.invalidate);
    return Future.wait([
      ref.read(internReviewsControllerProvider.future),
      ref.read(reviewMonthProvider.future),
    ]);
  });

  void _write() {
    // The Lead may have decided since this page was loaded.
    _reviews.reload();
    unawaited(openForm<void>(RoutePaths.internReviewWrite));
  }

  Future<void> _open(MonthlyReview review) async {
    final month = ref.read(reviewMonthProvider);
    await openRow(
      review,
      path: RoutePaths.internReviewPath(review.id),
      item: internReviewProvider(review.id),
      list: () => internReviewsControllerProvider,
      rows: () => ref.read(internReviewsControllerProvider.notifier),
      reload: () => _reviews.reload(),
    );
    // The month on top can be that review's.
    if (mounted) hideIfReloaded(reviewMonthProvider, since: month);
  }

  @override
  Widget build(BuildContext context) {
    final readOnly = ref.watch(whyReadOnlyProvider);
    final month = watchUpToDate(reviewMonthProvider);
    final list = watchUpToDate(internReviewsControllerProvider);
    return MuWorkspacePage(
      title: 'Monthly review',
      bottom: switch (month.value) {
        final month? when readOnly == null && month.canWrite => ReviewButton(
          month.status,
          onPressed: _write,
        ),
        _ => null,
      },
      body: list.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (error, _) =>
            ErrorRetryView(error: error, onRetry: () => _reload().ignore()),
        data: (view) {
          final reviews = view.paged.items;
          return MuPagedListView<MonthlyReview>(
            state: view.paged,
            grouped: true,
            onRefresh: _reload,
            onLoadMore: () =>
                ref.read(internReviewsControllerProvider.notifier).loadMore(),
            header: [
              month.when(
                skipError: true,
                skipLoadingOnReload: true,
                loading: () => const SizedBox(
                  height: 96,
                  child: Center(child: MuDotsLoader()),
                ),
                error: (error, _) => MuRetryLine(
                  ApiException.messageFor(error),
                  onRetry: () => _reload().ignore(),
                ),
                data: (month) => _MonthCard(
                  month,
                  reviews: reviews,
                  // On another day the list can still be the one from before.
                  isLatest: !list.isReloading && !list.hasError,
                  readOnly: readOnly,
                ),
              ),
              if (reviews.isNotEmpty) const MuSectionEyebrow('Your reviews'),
            ],
            empty: const MuStateDisplay(
              variant: MuStateVariant.noResults,
              size: MuStateSize.sm,
              title: 'No reviews yet',
              description:
                  'The ones you send show up here, with what was decided.',
            ),
            itemBuilder: (context, review, i) => _ReviewRow(
              review,
              divider: i < reviews.length - 1,
              onTap: () => unawaited(_open(review)),
            ),
          );
        },
      ),
    );
  }
}

/// The month that can be reviewed now, or the next one: how far its review
/// is, what to do about it, and what the Lead wrote about it.
class _MonthCard extends ConsumerWidget {
  const _MonthCard(
    this.month, {
    required this.reviews,
    required this.isLatest,
    required this.readOnly,
  });

  final ReviewMonth month;

  /// The latest reviews.
  final List<MonthlyReview> reviews;

  /// Whether they are as new as [month], so that one that isn't among them
  /// wasn't sent.
  final bool isLatest;

  /// Why the intern can't send any, if they can't.
  final String? readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final body = mu.text.body.copyWith(color: mu.colors.ink2);
    final sent = reviews
        .where((review) => review.id == month.reviewId)
        .firstOrNull;
    final addedOn = ref.watch(internOverviewProvider).value?.addedOn;
    final missed = isLatest && readOnly == null && addedOn != null
        ? month.missedBefore(reviews, addedOn: addedOn)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(formatMonth(month.month), style: mu.text.title3),
              if (month.status case final status?) ...[
                const SizedBox(height: MuSpacing.space2),
                MuPill(
                  reviewStatusLabel(status),
                  tone: reviewStatusLook(status).pill,
                  icon: reviewStatusLook(status).icon,
                ),
              ],
              if (reviewMonthNote(month, readOnly: readOnly)
                  case final note?) ...[
                const SizedBox(height: MuSpacing.space2),
                Text(note, style: body),
              ],
              if (missed != null) ...[
                const SizedBox(height: MuSpacing.space2),
                Text(
                  'You didn’t send a review for ${formatMonth(missed)}.',
                  style: body,
                ),
              ],
            ],
          ),
        ),
        if (month.reviewNote case final note?) ...[
          const SizedBox(height: MuSpacing.space3),
          LeadRemarkCard(note, by: sent?.reviewedByName),
        ],
      ],
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow(this.review, {required this.divider, required this.onTap});

  final MonthlyReview review;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final look = reviewStatusLook(review.status);
    return MuFeedRow(
      leading: MuFeedIcon(look.icon, tone: look.tone),
      subject: formatMonth(review.month),
      time: [
        if (review.status case final status?) reviewStatusLabel(status),
        if (review.reviewNote != null) 'With a note',
      ].join(' · '),
      divider: divider,
      onTap: onTap,
    );
  }
}
