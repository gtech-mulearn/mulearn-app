import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/mentor/data/mentor_applications_data.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';
import 'package:mulearn_app/features/mentor/domain/repositories/mentor_applications_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mentor_applications_providers.g.dart';

@riverpod
MentorApplicationsRepository mentorApplicationsRepository(Ref ref) =>
    MentorApplicationsRepositoryImpl(
      MentorApplicationsRemoteDataSource(ref.watch(dioProvider)),
    );

/// What a new application starts from: an approved mentor's profile, else
/// the answers every application of the user shares (about, expertise,
/// hours, LinkedIn) from one of their own. The backend shows the profile
/// only once the Mentor role is verified, and a new application overwrites
/// those shared answers (`MentorRegisterSerializer.create`), so a form
/// opened blank would replace them. Null when the user has no application
/// yet; an error, not a blank form, when their own can't be read.
@Riverpod(retry: noRetry)
Future<MentorProfileSnapshot?> mentorProfileSnapshot(Ref ref) async {
  final repository = ref.watch(mentorApplicationsRepositoryProvider);
  if (await repository.snapshot() case final profile?) return profile;
  final applications = await ref.watch(mentorApplicationsProvider.future);
  if (applications.isEmpty) return null;
  // Its tier and reason stay its own: a new form reads only the shared ones.
  return repository.ownApplication(applications.first.id);
}

/// One of the user's applications with its answers, to edit it or send it
/// again (null when the backend doesn't find it).
@Riverpod(retry: noRetry)
Future<MentorProfileSnapshot?> mentorOwnApplication(Ref ref, String id) =>
    ref.watch(mentorApplicationsRepositoryProvider).ownApplication(id);

/// Every Interest Group, for "which will you mentor?".
@Riverpod(retry: noRetry)
Future<List<MentorChoice>> mentorIgChoices(Ref ref) =>
    ref.watch(mentorApplicationsRepositoryProvider).interestGroups();

/// Companies a Company Mentor can apply from.
@Riverpod(retry: noRetry)
Future<List<MentorChoice>> mentorCompanyChoices(Ref ref) =>
    ref.watch(mentorApplicationsRepositoryProvider).companies();

/// Colleges matching [query] (2+ characters), kept briefly so going back
/// over a search doesn't ask again.
@Riverpod(retry: noRetry)
Future<List<MentorChoice>> mentorCollegeSearch(Ref ref, String query) async {
  if (query.trim().length < 2) return const [];
  ref.keepRecent();
  return ref
      .watch(mentorApplicationsRepositoryProvider)
      .searchColleges(query.trim());
}

/// Sends, edits or resubmits an application, then refreshes the session's
/// list (which drives the home tile and the applications screen).
@riverpod
class MentorApplicationSender extends _$MentorApplicationSender {
  @override
  FutureOr<void> build() {}

  /// Sends [draft] as a new application, or as [editingId]'s changes; with
  /// [resubmit], sends that rejected application again. Returns the
  /// backend's message; throws `ApiException` on failure.
  Future<String> send(
    MentorApplicationDraft draft, {
    String? editingId,
    bool resubmit = false,
  }) async {
    final link = ref.keepAlive();
    state = const AsyncLoading();
    try {
      final repo = ref.read(mentorApplicationsRepositoryProvider);
      final message = editingId == null
          ? await repo.submit(draft)
          : await repo.update(editingId, draft, resubmit: resubmit);
      ref
        ..invalidate(mentorProfileSnapshotProvider)
        ..invalidate(mentorOwnApplicationProvider);
      if (ref.mounted) state = const AsyncData(null);
      return message;
    } catch (e, st) {
      if (ref.mounted) state = AsyncError(e, st);
      rethrow;
    } finally {
      // Also after a refusal: a reviewer may have decided meanwhile ("Your
      // mentor application is already approved…"), and the list should say
      // so when the user goes back.
      ref.invalidate(mentorApplicationsProvider);
      link.close();
    }
  }
}
