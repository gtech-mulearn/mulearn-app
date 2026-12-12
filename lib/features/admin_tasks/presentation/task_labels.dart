import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';

/// "IG mentor" for [TaskSource.igMentor].
String taskSourceLabel(TaskSource source) => switch (source) {
  TaskSource.platform => 'Platform',
  TaskSource.company => 'Company',
  TaskSource.igMentor => 'IG mentor',
  TaskSource.campusMentor => 'Campus mentor',
};

/// "Inactive" for [TaskStatusFilter.inactive].
String taskStatusLabel(TaskStatusFilter status) => switch (status) {
  TaskStatusFilter.all => 'All',
  TaskStatusFilter.active => 'Active',
  TaskStatusFilter.inactive => 'Inactive',
};

/// A row's second line: "Inactive · #intro-to-git · Web Development ·
/// Practice".
String taskRowSummary(AdminTaskRow task) => [
  if (!task.active) 'Inactive',
  if (task.hashtag.isNotEmpty) task.hashtag,
  ?task.interestGroup,
  ?task.type,
].join(' · ');
