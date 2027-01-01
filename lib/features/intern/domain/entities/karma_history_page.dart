import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_entry.dart';
import 'package:mulearn_app/features/intern/domain/entities/pending_karma.dart';

/// A page of the intern's karma history. Each comes with all the tasks whose
/// karma isn't decided yet.
typedef KarmaHistoryPage = ({
  InternPage<KarmaEntry> entries,
  List<PendingKarma> pending,
});
