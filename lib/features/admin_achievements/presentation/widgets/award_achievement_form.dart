import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/providers/admin_achievements_providers.dart';

/// Gives a member an achievement by hand: their muid and the achievement
/// ([achievement] when opened from one). The backend skips the
/// achievement's rules.
class AwardAchievementForm extends ConsumerStatefulWidget {
  const AwardAchievementForm({this.achievement, super.key});

  final AdminAchievement? achievement;

  /// Opens the form; resolves to `true` once the achievement is awarded.
  static Future<bool?> show(
    BuildContext context, {
    AdminAchievement? achievement,
  }) => showMuSheet<bool>(
    context,
    builder: (_) => AwardAchievementForm(achievement: achievement),
  );

  @override
  ConsumerState<AwardAchievementForm> createState() =>
      _AwardAchievementFormState();
}

class _AwardAchievementFormState extends ConsumerState<AwardAchievementForm> {
  final _formKey = GlobalKey<FormState>();
  final _muid = TextEditingController();
  late String? _achievementId = widget.achievement?.id;
  bool _busy = false;

  @override
  void dispose() {
    _muid.dispose();
    super.dispose();
  }

  Future<void> _award(List<AdminAchievement> achievements) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final achievement = achievements
        .where((a) => a.id == _achievementId)
        .firstOrNull;
    if (achievement == null) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(achievementActionsProvider.notifier)
          .award(muid: _muid.text.trim(), achievement: achievement);
      if (!mounted) return;
      MuToast.show(
        context,
        message: 'Achievement awarded',
        type: MuToastType.success,
      );
      Navigator.of(context).pop(true);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final catalogue = ref.watch(achievementCatalogueProvider);
    final achievements = catalogue.value ?? [?widget.achievement];
    // The catalogue screen keeps the failure, so reopening the form can't
    // fix it; Retry here can.
    final failed =
        catalogue.hasError && !catalogue.hasValue && !catalogue.isLoading;
    final content = Form(
      key: _formKey,
      child: MuFormSheet(
        title: 'Award an achievement',
        lead:
            "It skips the achievement's rules and shows on the member's "
            'profile straight away.',
        action: MuButton(
          label: 'Award achievement',
          block: true,
          loading: _busy,
          loadingLabel: 'Awarding',
          onPressed: _busy ? null : () => unawaited(_award(achievements)),
        ),
        children: [
          MuTextField(
            label: 'Member muid',
            controller: _muid,
            hint: 'name@mulearn',
            help: 'As it shows on their profile',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofocus: widget.achievement != null,
            validator: (v) =>
                (v ?? '').trim().isEmpty ? "Enter the member's muid." : null,
          ),
          MuSelectField(
            label: 'Achievement',
            hint: 'Pick an achievement',
            loading: catalogue.isLoading && !catalogue.hasValue,
            error: failed ? "Achievements couldn't load." : null,
            options: [for (final a in achievements) MuOption(a.id, a.name)],
            value: _achievementId,
            onChanged: (v) => setState(() => _achievementId = v),
            validator: (_) =>
                _achievementId == null ? 'Pick the achievement.' : null,
          ),
          if (failed)
            Align(
              alignment: Alignment.centerLeft,
              child: MuButton(
                label: 'Retry',
                variant: MuButtonVariant.ghost,
                size: MuButtonSize.small,
                onPressed: () => ref.invalidate(achievementCatalogueProvider),
              ),
            ),
        ],
      ),
    );
    return MuDiscardGuard(
      controllers: [_muid],
      dirty: _achievementId != widget.achievement?.id,
      saving: _busy,
      child: content,
    );
  }
}
