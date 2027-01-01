import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';

/// A page of the members of an intern's team. Each comes with the team
/// itself, null if that can't be read.
typedef TeamMembersPage = ({InternTeam? team, InternPage<TeamMember> members});
