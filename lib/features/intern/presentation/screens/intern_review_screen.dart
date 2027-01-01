import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_markdown.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/hides_changed.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/named_tasks.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_button.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';

/// One monthly review: what became of it, what the Lead wrote, and what the
/// intern sent. While its month is open the intern can change it.
class InternReviewScreen extends ConsumerStatefulWidget {
  const InternReviewScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<InternReviewScreen> createState() => _InternReviewScreenState();
}

class _InternReviewScreenState extends ConsumerState<InternReviewScreen>
    with HidesOutdated<InternReviewScreen>, HidesChanged<InternReviewScreen> {
  @override
  List<Shown> get changing => [internReviewProvider(widget.id)];

  void _change() {
    // The Lead may have decided since this page was loaded.
    ref
      ..invalidate(internReviewProvider(widget.id))
      ..invalidate(reviewMonthProvider);
    unawaited(openForm<void>(RoutePaths.internReviewWrite));
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = internReviewProvider(widget.id);
    final readOnly = ref.watch(whyReadOnlyProvider);
    final month = ref.watch(reviewMonthProvider).value;
    bool canChange(MonthlyReview review) =>
        readOnly == null && month != null && month.canChange(review);
    return InternItemPage<MonthlyReview>(
      title: 'Monthly review',
      item: watchUpToDate(provider),
      reload: () {
        ref.invalidate(reviewMonthProvider);
        return ref.refresh(provider.future);
      },
      missingTitle: 'Review not found',
      missingText: 'It may belong to another account.',
      orGoTo: RoutePaths.internReviews,
      bottom: (review) => canChange(review)
          ? ReviewButton(review.status, onPressed: _change)
          : null,
      builder: (review) => [
        Semantics(
          header: true,
          child: Text(formatMonth(review.month), style: mu.text.title2),
        ),
        if (review.status case final status?) ...[
          const SizedBox(height: MuSpacing.space3),
          Align(
            alignment: Alignment.centerLeft,
            child: MuPill(
              reviewStatusLabel(status),
              tone: reviewStatusLook(status).pill,
              icon: reviewStatusLook(status).icon,
            ),
          ),
        ],
        if (review.status
            case ReviewStatus.pending || ReviewStatus.rejected) ...[
          const SizedBox(height: MuSpacing.space3),
          _NextStep(review, canChange: canChange(review)),
        ],
        if (review.reviewNote case final note?) ...[
          const SizedBox(height: MuSpacing.space4),
          LeadRemarkCard(note, by: review.reviewedByName),
        ],
        for (final (field, text) in [
          (ReviewText.learningsField, review.learnings),
          (ReviewText.challengesField, review.challenges),
          (ReviewText.nextMonthPlanField, review.nextMonthPlan),
          (ReviewText.ownWordsField, review.ownWords),
          (ReviewText.blockersField, review.blockers),
          (ReviewText.suggestionsField, review.suggestions),
        ])
          if (text != null) ...[
            MuSectionEyebrow(reviewTextLabel(field, review.month)),
            // The dashboard shows this one, and only this one, as Markdown.
            if (field == ReviewText.ownWordsField)
              MuMarkdown(text, keepLineBreaks: true)
            else
              MuPlainText(text),
          ],
        if (review.tasks.isNotEmpty) ...[
          const MuSectionEyebrow('Tasks'),
          NamedTasks(review.tasks),
        ],
        if (_details(review) case final details when details.isNotEmpty) ...[
          const MuSectionEyebrow('Details'),
          MuSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: details,
            ),
          ),
        ],
      ],
    );
  }

  List<Widget> _details(MonthlyReview review) => [
    if (review.rating case final rating?)
      MuFact('How your month was', monthRatingLabel(rating)),
    if (review.leaveDays > 0) MuFact('Leave', countOf(review.leaveDays, 'day')),
    if (review.team case final team?) MuFact('Team', team.name),
    if (review.createdAt case final created?)
      // Of the first time, also after it was sent again.
      MuFact('First sent', formatDate(indiaDay(created))),
    if (review.reviewedAt case final decided?)
      MuFact(
        'Decided',
        [
          formatDate(indiaDay(decided)),
          if (review.reviewedByName case final name?) 'by $name',
        ].join(' '),
      ),
  ];
}

/// What happens next with a [review] that isn't approved. That goes by its
/// month: while it can't be loaded, there is a Retry instead.
class _NextStep extends ConsumerWidget {
  const _NextStep(this.review, {required this.canChange});

  final MonthlyReview review;
  final bool canChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final style = mu.text.body.copyWith(color: mu.colors.ink2);
    return ref
        .watch(reviewMonthProvider)
        .showingRetry
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          // Keeps the line's place.
          loading: () => Text('', style: style),
          error: (error, _) => MuRetryLine(
            ApiException.messageFor(error),
            onRetry: () => reloadInWorkspace(
              ref,
              () => ref.refresh(reviewMonthProvider.future),
            ).ignore(),
          ),
          data: (month) => Text(
            reviewNextStep(
                  review.status,
                  until: canChange ? month.closesOn : null,
                ) ??
                '',
            style: style,
          ),
        );
  }
}
