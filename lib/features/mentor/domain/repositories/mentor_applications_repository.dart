import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';

/// Applying to mentor (`api/dashboard/mentor/urls.py` §14). The list of the
/// user's applications is the session's (`mentorApplicationsProvider`).
/// Throws `ApiException` on failure, carrying the backend's message (e.g.
/// "You already have an active or pending IG mentor application.").
abstract interface class MentorApplicationsRepository {
  /// Sends a new application. Returns the backend's message.
  Future<String> submit(MentorApplicationDraft draft);

  /// Edits a pending application (everything but its tier and
  /// organisation), or sends a rejected one again ([resubmit]: it turns
  /// PENDING, and its tier and organisation may change).
  Future<String> update(
    String applicationId,
    MentorApplicationDraft draft, {
    bool resubmit = false,
  });

  /// One of the user's own applications with the profile answers, to edit
  /// it or send it again; null when the backend doesn't find it.
  Future<MentorProfileSnapshot?> ownApplication(String applicationId);

  /// An approved mentor's profile, to fill a new application with; null for
  /// everyone else (the backend allows only a verified Mentor).
  Future<MentorProfileSnapshot?> snapshot();

  /// Every Interest Group, to pick the ones to mentor.
  Future<List<MentorChoice>> interestGroups();

  /// Companies a Company Mentor can apply from.
  Future<List<MentorChoice>> companies();

  /// Colleges matching [query], for a Campus Mentor.
  Future<List<MentorChoice>> searchColleges(String query);
}
