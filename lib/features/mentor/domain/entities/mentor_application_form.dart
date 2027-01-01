import 'package:mulearn_app/core/session/mentor_application.dart';

/// A pick in the form's lists: an IG, a company or a college.
typedef MentorChoice = ({String id, String name});

/// Weekly hours a mentor can give (`UserMentor.HoursCommitment`).
const mentorHoursChoices = ['0-1', '1-2', '2-5', '5-10', '10+'];

/// The most Interest Groups one application may name (`MAX_PREFERRED_IGS`).
const maxPreferredIgs = 5;

/// An application's saved Interest Group ids, spelt as [list] spells them,
/// each group once. The backend matches ids ignoring letter case, so a saved
/// id can differ from the list's (#274); ids the list doesn't have are kept
/// as they are.
List<String> matchIgIds(Iterable<String> saved, List<MentorChoice> list) {
  final byKey = {for (final g in list) g.id.toLowerCase(): g.id};
  final seen = <String>{};
  return [
    for (final id in saved)
      if (seen.add(id.toLowerCase())) byKey[id.toLowerCase()] ?? id,
  ];
}

/// What the form sends to `POST/PATCH /dashboard/mentor/register/`, with the
/// dashboard's rules (`OnboardingFormSchema`) and the backend's
/// (`MentorRegisterSerializer`).
class MentorApplicationDraft {
  const MentorApplicationDraft({
    required this.tier,
    required this.about,
    required this.expertise,
    required this.reason,
    required this.preferredIgIds,
    this.organization,
    this.hours,
    this.linkedin = '',
  });

  final MentorTier tier;

  /// The company (Company Mentor) or college (Campus Mentor).
  final MentorChoice? organization;
  final String about;
  final List<String> expertise;
  final String reason;
  final List<String> preferredIgIds;
  final String? hours;
  final String linkedin;

  static const aboutMin = 50;
  static const aboutMax = 1000;
  static const reasonMin = 30;
  static const expertiseMin = 3;

  static final _linkedin = RegExp(
    r'^(https?://)?(www\.)?linkedin\.com/in/[\w\-.~:/?#\[\]@!$&()*+,;=]+/?$',
  );

  /// Field → what's wrong, in plain words. Empty when it can be sent.
  Map<MentorField, String> problems() => {
    if (tier.needsOrganization && organization == null)
      MentorField.organization: tier == MentorTier.campus
          ? 'Pick the college you will mentor at.'
          : 'Pick the company you mentor from.',
    if (about.trim().length < aboutMin)
      MentorField.about: 'Write at least $aboutMin characters about yourself.',
    // An emoji is one character, as the backend counts.
    if (about.trim().runes.length > aboutMax)
      MentorField.about: 'Keep it under $aboutMax characters.',
    if (expertise.length < expertiseMin)
      MentorField.expertise: 'Add at least $expertiseMin areas of expertise.',
    if (reason.trim().length < reasonMin)
      MentorField.reason: 'Write at least $reasonMin characters on why.',
    if (preferredIgIds.isEmpty)
      MentorField.interestGroups: 'Pick at least one Interest Group.',
    if (preferredIgIds.length > maxPreferredIgs)
      MentorField.interestGroups: 'Pick at most $maxPreferredIgs.',
    if (linkedin.trim().isNotEmpty && !_linkedin.hasMatch(linkedin.trim()))
      MentorField.linkedin:
          'Use your profile link, like https://www.linkedin.com/in/you',
  };

  /// The body. [applicationId] edits that application. One under review
  /// keeps its tier and organisation, so they're left out, as the dashboard
  /// does. A rejected one sent again ([resubmit]) may change them, so they go
  /// with it, the organisation as null when the new tier has none: left out,
  /// the backend would keep the old company or college.
  Map<String, Object?> toBody({String? applicationId, bool resubmit = false}) =>
      {
        'id': ?applicationId,
        if (applicationId == null || resubmit) ...{
          'mentor_tier': tier.value,
          if (organization != null)
            'org': organization!.id
          else if (resubmit)
            'org': null,
        },
        'about': about.trim(),
        'expertise': expertise.join(', '),
        'reason': reason.trim(),
        'preferred_ig_ids': preferredIgIds,
        if (hours != null) 'hours': hours,
        if (linkedin.trim().isNotEmpty) 'linkedin': linkedin.trim(),
      };
}

enum MentorField {
  tier,
  organization,
  about,
  expertise,
  reason,
  interestGroups,
  linkedin,
}

/// What the form fills in: the mentor's one profile (shared by all their
/// applications) and an application's own answers. From
/// `GET /dashboard/mentor/register/?id=` for an application the user is
/// editing or sending again, or from `GET /dashboard/mentor/profile/` (an
/// approved mentor's) for a new one.
class MentorProfileSnapshot {
  const MentorProfileSnapshot({
    this.about = '',
    this.expertise = const [],
    this.hours,
    this.linkedin = '',
    this.applications = const [],
  });

  final String about;
  final List<String> expertise;
  final String? hours;
  final String linkedin;
  final List<MentorApplicationAnswers> applications;

  MentorApplicationAnswers? application(String? id) {
    for (final a in applications) {
      if (a.id == id) return a;
    }
    return null;
  }
}

class MentorApplicationAnswers {
  const MentorApplicationAnswers({
    required this.id,
    required this.tier,
    this.organization,
    this.reason = '',
    this.preferredIgIds = const [],
  });

  final String id;
  final MentorTier? tier;
  final MentorChoice? organization;
  final String reason;
  final List<String> preferredIgIds;
}
