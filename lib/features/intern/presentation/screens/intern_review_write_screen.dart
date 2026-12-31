import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/closes_when_done.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/form_errors.dart';
import 'package:mulearn_app/core/widgets/mu_form_page.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/intern/domain/entities/month_rating.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_month.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/review_text.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/named_tasks.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/review_labels.dart';

/// The review of the month that is open: a new one, a change to the one that
/// waits for the Lead, or another try after they sent it back. Closes with
/// true once it is sent.
class InternReviewWriteScreen extends ConsumerStatefulWidget {
  const InternReviewWriteScreen({super.key});

  @override
  ConsumerState<InternReviewWriteScreen> createState() =>
      _InternReviewWriteScreenState();
}

class _InternReviewWriteScreenState
    extends ConsumerState<InternReviewWriteScreen> {
  /// Once the form is on the page it stays, whatever is loaded later:
  /// nothing that was typed goes away.
  final _form = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final loaded = ref.watch(reviewFormProvider);
    final readOnly = ref.watch(whyReadOnlyProvider);
    if (loaded.value case final start?
        when _form.currentState != null ||
            readOnly == null && start.month.canWrite) {
      return _ReviewForm(start, key: _form);
    }
    return MuWorkspacePage(
      title: 'Monthly review',
      body: loaded.showingRetry.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (error, _) => ErrorRetryView(
          error: error,
          onRetry: () => ref.read(reviewActionsProvider.notifier).reload(),
        ),
        data: (start) => SingleChildScrollView(
          padding: muListPadding,
          child: MuStateDisplay(
            variant: MuStateVariant.noResults,
            title: 'Nothing to send now',
            description: start.month.reviewId == null
                ? reviewMonthNote(start.month, readOnly: readOnly)
                : 'You’ve sent your review for '
                      '${formatMonth(start.month.month)} already.',
            action: MuButton(
              label: 'See your reviews',
              onPressed: () => context.canPop()
                  ? context.pop()
                  : context.go(RoutePaths.internReviews),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewForm extends ConsumerStatefulWidget {
  const _ReviewForm(this.start, {super.key});

  final ReviewStart start;

  @override
  ConsumerState<_ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends ConsumerState<_ReviewForm>
    with ClosesWhenDone<_ReviewForm>, FormErrors<_ReviewForm> {
  /// The month and what was sent for it, as the form shows them. They stand
  /// still while the form is sent, so the page doesn't change as it closes.
  late ReviewStart _now = widget.start;

  /// Another month's turn has come since.
  bool _over = false;

  /// What the fields said as the form opened.
  late final ReviewText _first = switch (widget.start.review) {
    final review? => ReviewText.of(review),
    null => const ReviewText(),
  };
  late MonthRating? _rating = _first.rating;
  late final _learnings = TextEditingController(text: _first.learnings);
  late final _challenges = TextEditingController(text: _first.challenges);
  late final _plan = TextEditingController(text: _first.nextMonthPlan);
  late final _ownWords = TextEditingController(text: _first.ownWords);
  late final _blockers = TextEditingController(text: _first.blockers);
  late final _suggestions = TextEditingController(text: _first.suggestions);
  bool _sending = false;

  /// An attempt failed. It can be saved all the same, with only the answer
  /// lost, so the review isn't known to be what the form opened with.
  bool _failed = false;

  @override
  List<String> get fields => const [
    ReviewText.ratingField,
    ReviewText.learningsField,
    ReviewText.challengesField,
    ReviewText.nextMonthPlanField,
    ReviewText.ownWordsField,
    ReviewText.blockersField,
    ReviewText.suggestionsField,
  ];

  List<TextEditingController> get _controllers => [
    _learnings,
    _challenges,
    _plan,
    _ownWords,
    _blockers,
    _suggestions,
  ];

  ReviewText get _typed => ReviewText(
    rating: _rating,
    learnings: _learnings.text,
    challenges: _challenges.text,
    nextMonthPlan: _plan.text,
    ownWords: _ownWords.text,
    blockers: _blockers.text,
    suggestions: _suggestions.text,
  );

  ReviewStatus? get _status => _now.review?.status;

  /// Why it can't be sent any more. Null while it can.
  String? get _closed {
    if (_over) return reviewOverLabel(_now.month.month);
    return _now.month.canWrite ? null : reviewMovedOnLabel(_status);
  }

  @override
  void didUpdateWidget(_ReviewForm old) {
    super.didUpdateWidget(old);
    if (_sending || !_take(widget.start)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _sayWhatChanged();
    });
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// Goes on with [start]. Returns whether something else can be done now
  /// than before.
  bool _take(ReviewStart start) {
    final before = (_status, _closed);
    if (start.month.month == _now.month.month) {
      _now = start;
    } else {
      _over = true;
    }
    return (_status, _closed) != before;
  }

  void _sayWhatChanged() => MuToast.show(
    context,
    message: _closed ?? reviewMovedOnLabel(_status),
    type: MuToastType.error,
  );

  Future<void> _send() async {
    // Two taps can land before the button is switched off.
    if (_sending) return;
    final text = _typed;
    final pending = _status == ReviewStatus.pending ? _now.review : null;
    if (pending != null && !_failed && text.isIn(pending)) {
      return closePage(orGoTo: RoutePaths.internReviews, result: false);
    }
    final problems = text.problems;
    if (problems.isNotEmpty) return showErrors(problems);
    setState(() => _sending = true);
    showErrors(const {});
    final reviews = ref.read(reviewActionsProvider.notifier);
    try {
      await (pending == null
          ? reviews.send(_now.month.month, text)
          : reviews.change(pending.id, text));
    } on Object catch (error) {
      return _explain(error);
    }
    if (!mounted) return;
    MuToast.show(
      context,
      message: pending == null
          ? 'Review sent. Your Lead looks at it next.'
          : 'Changes saved.',
      type: MuToastType.success,
    );
    closePage(orGoTo: RoutePaths.internReviews, result: true);
  }

  /// Says why it wasn't sent. When the backend refused it, something changed
  /// since the form opened: the Lead decided, another review was sent, or
  /// the month is over. Then the form goes on with how it is now.
  Future<void> _explain(Object error) async {
    ReviewStart? now;
    if (error case ApiException(statusCode: 400 || 409)) {
      try {
        now = await ref.read(reviewFormProvider.future);
      } on Object {
        // What the backend said is shown below.
      }
    }
    if (!mounted) return;
    final changed = _take(now ?? widget.start);
    setState(() {
      _sending = false;
      _failed = true;
    });
    changed ? _sayWhatChanged() : showFailure(error);
  }

  @override
  Widget build(BuildContext context) {
    final month = _now.month;
    return MuFormPage(
      title: 'Monthly review',
      submitLabel: switch (_status) {
        ReviewStatus.pending => 'Save changes',
        ReviewStatus.rejected => 'Send again',
        ReviewStatus.approved || null => 'Send review',
      },
      onSubmit: _closed == null ? () => unawaited(_send()) : null,
      sending: _sending,
      controllers: _controllers,
      dirty: _rating != _first.rating,
      fields: [
        _Top(_now, closed: _closed),
        MuChipField<MonthRating>(
          key: fieldKey(ReviewText.ratingField),
          label: 'How was your month? (optional)',
          values: MonthRating.values,
          labelOf: monthRatingLabel,
          selected: _rating,
          onChanged: _sending
              ? null
              : (rating) {
                  // A second tap takes it back.
                  setState(() => _rating = rating == _rating ? null : rating);
                  clearError(ReviewText.ratingField);
                },
          error: errorOf(ReviewText.ratingField),
        ),
        _text(ReviewText.learningsField, _learnings),
        _text(ReviewText.challengesField, _challenges),
        _text(ReviewText.nextMonthPlanField, _plan),
        _text(
          ReviewText.ownWordsField,
          _ownWords,
          max: ReviewText.ownWordsMax,
          help: 'Optional if you filled in one of the three above.',
        ),
        _text(ReviewText.blockersField, _blockers, optional: true),
        _text(ReviewText.suggestionsField, _suggestions, optional: true),
        _MonthTasks(
          month,
          onBack: () {
            if (mounted) ref.invalidate(reviewMonthProvider);
          },
        ),
      ],
    );
  }

  Widget _text(
    String field,
    TextEditingController controller, {
    int max = ReviewText.answerMax,
    String? help,
    bool optional = false,
  }) => MuTextField(
    key: fieldKey(field),
    enabled: !_sending,
    label: [
      reviewTextLabel(field, _now.month.month),
      if (optional) '(optional)',
    ].join(' '),
    controller: controller,
    help: help,
    minLines: 3,
    maxLines: 10,
    maxLength: max,
    textCapitalization: TextCapitalization.sentences,
    error: errorOf(field),
    onChanged: (_) {
      clearError(field);
      // It asks for any of the four.
      clearError(ReviewText.ownWordsField);
    },
  );
}

/// The month, what can be done until when, and what the Lead wrote when they
/// sent the review back.
class _Top extends StatelessWidget {
  const _Top(this.start, {required this.closed});

  final ReviewStart start;

  /// Why it can't be sent any more.
  final String? closed;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final (:month, :review) = start;
    final text =
        closed ??
        (review == null
            ? reviewMonthNote(month, readOnly: null)
            : reviewNextStep(review.status, until: month.closesOn));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(formatMonth(month.month), style: mu.text.title3),
        if (text != null) ...[
          const SizedBox(height: MuSpacing.space1),
          Text(text, style: mu.text.body.copyWith(color: mu.colors.ink2)),
        ],
        if (review?.reviewNote case final note?) ...[
          const SizedBox(height: MuSpacing.space3),
          LeadRemarkCard(note, by: review?.reviewedByName),
        ],
      ],
    );
  }
}

/// The tasks of the month, to look back at. The backend adds what is done to
/// the review.
class _MonthTasks extends StatelessWidget {
  const _MonthTasks(this.month, {required this.onBack});

  final ReviewMonth month;

  /// Called after coming back from a task.
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      MuSectionEyebrow('Tasks in ${formatMonth(month.month)}', top: 0),
      if (month.tasks.isNotEmpty) ...[
        NamedTasks(month.tasks, onBack: onBack),
        const SizedBox(height: MuSpacing.space2),
      ],
      Text(reviewExtrasLabel(month), style: context.mu.text.caption),
    ],
  );
}
