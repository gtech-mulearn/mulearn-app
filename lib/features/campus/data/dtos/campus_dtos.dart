import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_groups.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_student.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_summary.dart';
import 'package:mulearn_app/features/campus/domain/entities/execom.dart';
import 'package:mulearn_app/features/campus/domain/entities/student_activity.dart';

part 'campus_dtos.freezed.dart';
part 'campus_dtos.g.dart';

int _int(Object? v) => (v as num?)?.toInt() ?? 0;
String _str(Object? v) => v is String ? v : '';
DateTime? _time(Object? v) =>
    v is String && v.isNotEmpty ? DateTime.tryParse(v)?.toUtc() : null;

/// One row of `campus/execom/` (`ExecomMemberSerializer`).
ExecomMember parseExecomMember(Map<String, dynamic> json) {
  final ig = _str(json['ig_name']).trim();
  return ExecomMember(
    id: '${json['id'] ?? ''}',
    userId: '${json['user_id'] ?? ''}',
    fullName: _str(json['full_name']),
    muid: _str(json['muid']),
    roleTitle: _str(json['role_title']),
    igName: ig.isEmpty ? null : ig,
  );
}

/// One row of `campus/execom/search/`.
ExecomCandidate parseExecomCandidate(Map<String, dynamic> json) =>
    ExecomCandidate(
      id: '${json['id'] ?? ''}',
      fullName: _str(json['full_name']),
      muid: _str(json['muid']),
    );

/// `campus/campus-details/` (`CampusDetailsSerializer`).
CampusDetails parseCampusDetails(Map<String, dynamic> json) {
  final lead = json['lead'] as Map<String, dynamic>? ?? const {};
  String? text(Object? v) => v is String && v.trim().isNotEmpty
      ? v.trim()
      : v is num
      ? '$v'
      : null;
  return CampusDetails(
    totalMembers: _int(json['total_members']),
    karmaLast7Days: _int(json['karma_last_7_days']),
    karmaLast30Days: _int(json['karma_last_30_days']),
    activeIgCount: _int(json['active_ig_count']),
    level: text(json['campus_level']),
    rank: (json['rank'] as num?)?.toInt(),
    campusLead: text(lead['campus_lead']),
    leadEnabler: text(lead['enabler']),
  );
}

/// `campus/home-summary/` (`CampusDashboardSummaryAPIView`). Rows that
/// don't parse are skipped rather than failing the whole overview.
CampusSummary parseCampusSummary(Map<String, dynamic> json) {
  final campus = json['campus'] as Map<String, dynamic>? ?? const {};
  final funnel = json['member_funnel'] as Map<String, dynamic>? ?? const {};
  List<Map<String, dynamic>> rows(Object? v) => [
    if (v is List)
      for (final r in v)
        if (r is Map<String, dynamic>) r,
  ];
  return CampusSummary(
    orgId: _str(campus['org_id']),
    collegeName: _str(campus['college_name']),
    campusCode: _str(campus['campus_code']),
    zone: _str(campus['campus_zone']),
    stats: [
      for (final s in rows(json['stat_cards']))
        StatCard(
          key: _str(s['key']),
          label: _str(s['label']),
          value: s['value'] as num?,
          delta: s['delta'] as num?,
          deltaType: s['delta_type'] as String?,
          period: s['period'] as String?,
        ),
    ],
    funnel: [
      for (final f in rows(funnel['stages']))
        FunnelStage(
          key: _str(f['key']),
          label: _str(f['label']),
          count: _int(f['count']),
          percentage: (f['percentage'] as num?)?.toDouble() ?? 0,
        ),
    ],
    funnelMax: _int(funnel['max']),
    circleHealth: [
      for (final c in rows(json['circle_health']))
        if (c['circle_id'] is String)
          CircleHealth(
            circleId: c['circle_id'] as String,
            circleName: _str(c['circle_name']),
            igName: _str(c['ig_name']),
            memberCount: _int(c['member_count']),
            sessionsPerMonth: (c['sessions_per_month'] as num?) ?? 0,
            status: _str(c['status']).toLowerCase(),
            lastSessionAt: _time(c['last_session_at']),
          ),
    ],
    recentActivity: [
      for (final a in rows(json['recent_activity']))
        if (_time(a['created_at']) != null)
          CampusActivity(
            id: _str(a['id']),
            type: _str(a['type']),
            title: _str(a['title']),
            createdAt: _time(a['created_at'])!,
            actorName:
                (a['actor'] as Map<String, dynamic>?)?['full_name'] as String?,
            actorMuid:
                (a['actor'] as Map<String, dynamic>?)?['muid'] as String?,
          ),
    ],
  );
}

/// `campus/weekly-karma/`: date keys only (the college name is skipped),
/// oldest first.
List<KarmaDay> parseWeeklyKarma(Map<String, dynamic> json) {
  final days = <KarmaDay>[];
  for (final e in json.entries) {
    final date = DateTime.tryParse(e.key);
    if (date == null || e.value is! num) continue;
    days.add((
      day: DateTime(date.year, date.month, date.day),
      karma: (e.value as num).toInt(),
    ));
  }
  days.sort((a, b) => a.day.compareTo(b.day));
  return days;
}

/// One row of `campus/learning-circles/`.
@freezed
abstract class CampusCircleDto with _$CampusCircleDto {
  const factory CampusCircleDto({
    required String id,
    @Default('') String name,
    String? igName,
    @Default(0) int memberCount,
    @Default(0) int meetingCount,
    String? lastMeetingTime,
  }) = _CampusCircleDto;

  const CampusCircleDto._();

  factory CampusCircleDto.fromJson(Map<String, dynamic> json) =>
      _$CampusCircleDtoFromJson(json);

  CampusCircle toDomain() => CampusCircle(
    id: id,
    name: name,
    igName: igName ?? '',
    memberCount: memberCount,
    meetingCount: meetingCount,
    lastMeetingTime: _time(lastMeetingTime),
  );
}

/// One row of `campus/students/<muid>/activity/` (`StudentActivityTimelineSerializer`).
@freezed
abstract class StudentActivityDto with _$StudentActivityDto {
  const factory StudentActivityDto({
    required String id,
    required String createdAt,
    @Default('') String taskName,
    String? igName,
    @Default(0) int karma,
    @Default('Pending') String status,
  }) = _StudentActivityDto;

  const StudentActivityDto._();

  factory StudentActivityDto.fromJson(Map<String, dynamic> json) =>
      _$StudentActivityDtoFromJson(json);

  StudentActivity toDomain() => StudentActivity(
    id: id,
    taskName: taskName,
    igName: (igName ?? '').isEmpty ? null : igName,
    karma: karma,
    status: status,
    createdAt: DateTime.parse(createdAt).toUtc(),
  );
}

/// One row of `campus/student-details/` (`CampusStudentDetailsSerializer`).
@freezed
abstract class CampusStudentDto with _$CampusStudentDto {
  const factory CampusStudentDto({
    @Default('') String fullName,
    @Default('') String muid,
    @Default(0) int karma,
    int? rank,
    @Default('') String level,
    String? joinDate,
    String? lastKarmaGained,
    String? graduationYear,
    String? department,
    @Default(false) bool isAlumni,
    @Default(0) int igCount,
    @Default(0) int lcCount,
    String? userId,
  }) = _CampusStudentDto;

  const CampusStudentDto._();

  factory CampusStudentDto.fromJson(Map<String, dynamic> json) =>
      _$CampusStudentDtoFromJson(json);

  CampusStudent toDomain() => CampusStudent(
    fullName: fullName,
    muid: muid,
    karma: karma,
    rank: rank,
    level: level,
    isAlumni: isAlumni,
    igCount: igCount,
    lcCount: lcCount,
    joinedAt: _time(joinDate),
    lastKarmaAt: _time(lastKarmaGained),
    graduationYear: (graduationYear ?? '').isEmpty ? null : graduationYear,
    department: (department ?? '').isEmpty ? null : department,
    userId: (userId ?? '').isEmpty ? null : userId,
  );
}
