import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_overview_provider.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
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
    with HidesOutdated<InternReviewsScreen>, OpensRows<InternReviewsScreen> {
  ReviewActions get _reviews => ref.read(reviewActionsProvider.notifier);

  @override
  void initState() {
    super.initState();
    // A form that was opened by a link leads here once it has sent a review.
    hideIfReloaded(reviewMonthProvider);
  }

  Future<void> _reload() => reloadInWorkspace(ref, () {
    _reviews.reload();
    invalidateWhyReadOnly(ref.invalidate);
    return Future.wait([
      ref.read(internReviewsControllerProvider.future),
      ref.read(reviewMonthProvider.future),
    ]);
  });

  /// Opens the form, and shows what was sent there.
  Future<void> _write() async {
    // The Lead may have decided since this page was loaded.
    _reviews.reload();
    final sent =
        await context.push<bool>(RoutePaths.internReviewWrite) ?? false;
    if (!sent || !mounted) return;
    hideOutdated(internReviewsControllerProvider);
    hideOutdated(reviewMonthProvider);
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
    return MuWorkspacePage(
      title: 'Monthly review',
      bottom: switch (month.value) {
        final month? when readOnly == null && month.canWrite => ReviewButton(
          month.status,
          onPressed: () => unawaited(_write()),
        ),
        _ => null,
      },
      body: watchUpToDate(internReviewsControllerProvider).when(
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
                data: (month) =>
                    _MonthCard(month, reviews: reviews, readOnly: readOnly),
              ),
              if (reviews.isNotEmpty) const MuSectionEyebrow('Your reviews'),
            ],
            empty: const MuStateDisplay(
              variant: MuStateVariant.noResults,
              size: MuStateSize.sm,
              title: 'No reviews yet',
              description:
                  'The ones you send show up here, with what your Lead '
                  'decides.',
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
/// is, what to do about it, and what the Lead wrote when they sent it back.
class _MonthCard extends ConsumerWidget {
  const _MonthCard(this.month, {required this.reviews, required this.readOnly});

  final ReviewMonth month;

  /// The latest reviews.
  final List<MonthlyReview> reviews;

  /// Why the intern can't send any, if they can't.
  final String? readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final body = mu.text.body.copyWith(color: mu.colors.ink2);
    final sent = reviews
        .where((review) => review.id == month.reviewId)
        .firstOrNull;
    final missed = _missed(ref.watch(internOverviewProvider).value?.addedOn);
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
        if (month.reviewNote case final note?
            when month.status == ReviewStatus.rejected) ...[
          const SizedBox(height: MuSpacing.space3),
          LeadRemarkCard(note, by: sent?.reviewedByName),
        ],
      ],
    );
  }

  /// The month before, once it is too late for its review, if there is none.
  /// Not for someone who wasn't there yet when it began, on [addedOn], or who
  /// isn't there now.
  DateTime? _missed(DateTime? addedOn) {
    if (readOnly != null || month.isOpen || addedOn == null) return null;
    final last = firstOfMonth(addDays(month.month, -1));
    return addedOn.isBefore(last) &&
            reviews.every((review) => review.month != last)
        ? last
        : null;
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
        if (review.reviewNote != null) 'Note from your Lead',
      ].join(' · '),
      divider: divider,
      onTap: onTap,
    );
  }
}
