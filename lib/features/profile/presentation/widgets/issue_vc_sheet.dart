import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_achievement.dart';
import 'package:mulearn_app/features/profile/domain/entities/vc_credential_info.dart';
import 'package:mulearn_app/features/profile/domain/entities/vc_credential_type.dart';
import 'package:mulearn_app/features/profile/domain/entities/vc_subject_info.dart';
import 'package:mulearn_app/features/profile/presentation/providers/achievements_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/vc_issuance_controller.dart';

final _qseverseAppStoreUri = Uri.parse(
  'https://apps.apple.com/us/app/qs-passport/id6477819506',
);
final _qseversePlayStoreUri = Uri.parse(
  'https://play.google.com/store/apps/details?id=com.qseverse.passport',
);

/// Shows an already-issued credential's QR, or walks the user through linking
/// QSeverse / picking a connected DID and issuing one. Mirrors the web
/// dashboard's `IssueVCModal` as a bottom sheet.
class IssueVcSheet extends ConsumerStatefulWidget {
  const IssueVcSheet({
    required this.achievement,
    required this.muid,
    required this.userName,
    super.key,
    this.userEmail,
  });

  final UserAchievement achievement;
  final String muid;
  final String userName;
  final String? userEmail;

  /// Opens the sheet over [context].
  static Future<void> show(
    BuildContext context, {
    required UserAchievement achievement,
    required String muid,
    required String userName,
    String? userEmail,
  }) => showMuSheet<void>(
    context,
    builder: (_) => IssueVcSheet(
      achievement: achievement,
      muid: muid,
      userName: userName,
      userEmail: userEmail,
    ),
  );

  @override
  ConsumerState<IssueVcSheet> createState() => _IssueVcSheetState();
}

class _IssueVcSheetState extends ConsumerState<IssueVcSheet> {
  String? _selectedDid;
  String? _localError;

  Future<void> _issue(String did) async {
    final email = widget.userEmail?.trim() ?? '';
    if (email.isEmpty) {
      setState(
        () => _localError =
            'Your account email is required to issue a credential. '
            'Update your profile and try again.',
      );
      return;
    }
    final achievement = widget.achievement.achievement;
    if (!achievement.hasVcTemplate) {
      setState(
        () => _localError =
            'This achievement is not configured with a QSeverse template.',
      );
      return;
    }
    setState(() => _localError = null);
    await ref
        .read(vcIssuanceControllerProvider.notifier)
        .issue(
          muid: widget.muid,
          // Backend `issue-vc/` expects the catalog `Achievement.id`, not the
          // `UserAchievementsLog.id` row ID.
          achievementId: achievement.id,
          subjectInfo: VcSubjectInfo(
            type: VcCredentialType.badge,
            did: did,
            name: widget.userName.trim(),
            email: email,
          ),
          credentialInfo: VcCredentialInfo(
            courseName: achievement.achievementName,
            name: achievement.achievementName,
            tags: achievement.tags,
            description: achievement.description ?? '',
          ),
          templateId: achievement.templateId!,
        );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final issuance = ref.watch(vcIssuanceControllerProvider);
    final achievement = widget.achievement.achievement;
    final name = achievement.achievementName;
    final savedUrl = widget.achievement.vcUrl?.trim() ?? '';
    final issuedUrl = widget.achievement.isIssued && savedUrl.isNotEmpty
        ? savedUrl
        : issuance.value?.firstOrNull?.message;

    final Widget content;
    if (issuedUrl != null && issuedUrl.isNotEmpty) {
      content = _Issued(vcUrl: issuedUrl, description: achievement.description);
    } else if (!achievement.hasVcTemplate) {
      content = const _Message(
        icon: LucideIcons.award,
        title: 'Credential unavailable',
        body: 'This badge is not linked to a Verifiable Credential template.',
      );
    } else {
      final didsState = ref.watch(connectedDidsProvider(widget.muid));
      content = didsState.when(
        loading: () => const SizedBox(
          height: 160,
          child: Center(child: MuDotsLoader(label: 'Finding your wallet…')),
        ),
        error: (error, _) => _Message(
          icon: LucideIcons.alertCircle,
          title: "Couldn't reach your wallet",
          body: ApiException.messageFor(error),
          action: MuButton(
            label: 'Try again',
            variant: MuButtonVariant.outline,
            block: true,
            onPressed: () => ref.invalidate(connectedDidsProvider(widget.muid)),
          ),
        ),
        data: (dids) {
          if (dids.isEmpty) {
            return _NoDidOnboarding(
              refreshing: didsState.isRefreshing,
              onPlayStore: () => unawaited(
                ref.read(openExternalProvider)(_qseversePlayStoreUri),
              ),
              onAppStore: () => unawaited(
                ref.read(openExternalProvider)(_qseverseAppStoreUri),
              ),
              onRefresh: () =>
                  ref.invalidate(connectedDidsProvider(widget.muid)),
            );
          }
          final did = dids.contains(_selectedDid) ? _selectedDid! : dids.first;
          final errorText =
              _localError ??
              (issuance.hasError
                  ? ApiException.messageFor(issuance.error!)
                  : null);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Issue this badge as a verifiable credential to your QSeverse wallet.',
                style: mu.text.body.copyWith(color: c.ink2),
              ),
              if ((achievement.description ?? '').trim().isNotEmpty) ...[
                const SizedBox(height: MuSpacing.space3),
                Container(
                  padding: const EdgeInsets.all(MuSpacing.space3),
                  decoration: BoxDecoration(
                    color: c.cobaltTint,
                    borderRadius: BorderRadius.circular(MuRadii.control),
                  ),
                  child: Text(
                    achievement.description!.trim(),
                    style: mu.text.caption.copyWith(color: c.cobaltText),
                  ),
                ),
              ],
              const SizedBox(height: MuSpacing.space4),
              if (dids.length > 1) ...[
                Text('SELECT DID', style: mu.text.eyebrow),
                const SizedBox(height: MuSpacing.space2),
                for (var i = 0; i < dids.length; i++) ...[
                  MuRadioCard<String>(
                    value: dids[i],
                    groupValue: did,
                    title: 'DID ${i + 1}: ${_short(dids[i])}',
                    icon: LucideIcons.wallet,
                    onChanged: issuance.isLoading
                        ? null
                        : (v) => setState(() => _selectedDid = v),
                  ),
                  const SizedBox(height: MuSpacing.space2),
                ],
              ] else
                _DidRow(did: did),
              if (errorText != null) ...[
                const SizedBox(height: MuSpacing.space3),
                Text(
                  errorText,
                  style: mu.text.caption.copyWith(color: c.danger),
                ),
              ],
              const SizedBox(height: MuSpacing.space4),
              MuButton(
                label: 'Issue credential',
                block: true,
                loading: issuance.isLoading,
                loadingLabel: 'Issuing…',
                onPressed: issuance.isLoading ? null : () => _issue(did),
              ),
            ],
          );
        },
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        0,
        MuSpacing.space5,
        MuSpacing.space5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            (issuedUrl != null && issuedUrl.isNotEmpty
                    ? 'Credential'
                    : 'Issue credential')
                .toUpperCase(),
            style: mu.text.eyebrow,
          ),
          const SizedBox(height: 6),
          Semantics(header: true, child: Text(name, style: mu.text.title2)),
          const SizedBox(height: MuSpacing.space4),
          content,
        ],
      ),
    );
  }

  static String _short(String did) => did.length > 32
      ? '${did.substring(0, 20)}…${did.substring(did.length - 8)}'
      : did;
}

class _NoDidOnboarding extends StatelessWidget {
  const _NoDidOnboarding({
    required this.refreshing,
    required this.onPlayStore,
    required this.onAppStore,
    required this.onRefresh,
  });

  final bool refreshing;
  final VoidCallback onPlayStore;
  final VoidCallback onAppStore;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(MuSpacing.space4),
          decoration: BoxDecoration(
            color: c.surfaceSunk,
            borderRadius: BorderRadius.circular(MuRadii.control),
            border: Border.all(color: c.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.wallet, size: MuSizes.iconMd, color: c.ink),
                  const SizedBox(width: MuSpacing.space2),
                  Expanded(
                    child: Text('No DID linked yet', style: mu.text.title3),
                  ),
                ],
              ),
              const SizedBox(height: MuSpacing.space2),
              Text(
                'To issue a Verifiable Credential, link your QSeverse wallet first:',
                style: mu.text.body.copyWith(color: c.ink2),
              ),
              const SizedBox(height: MuSpacing.space3),
              const _StepLine(
                number: '1',
                text: 'Download the QSeverse app from Play Store or App Store.',
              ),
              const SizedBox(height: MuSpacing.space2),
              const _StepLine(
                number: '2',
                text: 'Sign in with your μLearn account.',
              ),
              const SizedBox(height: MuSpacing.space2),
              const _StepLine(
                number: '3',
                text: 'Your DID links automatically, then tap Refresh below.',
              ),
            ],
          ),
        ),
        const SizedBox(height: MuSpacing.space4),
        Row(
          children: [
            Expanded(
              child: MuButton(
                label: 'Play Store',
                icon: LucideIcons.externalLink,
                variant: MuButtonVariant.outline,
                onPressed: onPlayStore,
              ),
            ),
            const SizedBox(width: MuSpacing.space2),
            Expanded(
              child: MuButton(
                label: 'App Store',
                icon: LucideIcons.externalLink,
                variant: MuButtonVariant.outline,
                onPressed: onAppStore,
              ),
            ),
          ],
        ),
        const SizedBox(height: MuSpacing.space3),
        MuButton(
          label: 'Refresh DIDs',
          icon: LucideIcons.refreshCw,
          block: true,
          loading: refreshing,
          loadingLabel: 'Checking…',
          onPressed: refreshing ? null : onRefresh,
        ),
      ],
    );
  }
}

class _StepLine extends StatelessWidget {
  const _StepLine({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.cobaltTint,
            shape: BoxShape.circle,
          ),
          child: Text(
            number,
            style: mu.text.label.copyWith(color: c.cobaltText),
          ),
        ),
        const SizedBox(width: MuSpacing.space2),
        Expanded(
          child: Text(text, style: mu.text.body.copyWith(color: c.ink2)),
        ),
      ],
    );
  }
}

class _DidRow extends StatelessWidget {
  const _DidRow({required this.did});

  final String did;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Semantics(
      label: 'Wallet $did',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(MuSpacing.space4),
        decoration: BoxDecoration(
          color: c.surfaceSunk,
          borderRadius: BorderRadius.circular(MuRadii.control),
        ),
        child: Row(
          children: [
            Icon(LucideIcons.wallet, size: MuSizes.iconSm, color: c.ink3),
            const SizedBox(width: MuSpacing.space2),
            Expanded(
              child: Text(
                did,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: mu.text.codeSm.copyWith(color: c.ink2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: c.surfaceSunk,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: MuSizes.iconMd, color: c.ink2),
        ),
        const SizedBox(height: MuSpacing.space3),
        Text(title, style: mu.text.title3),
        const SizedBox(height: MuSpacing.space1),
        Text(body, style: mu.text.body.copyWith(color: c.ink2)),
        if (action != null) ...[
          const SizedBox(height: MuSpacing.space4),
          action!,
        ],
      ],
    );
  }
}

class _Issued extends StatelessWidget {
  const _Issued({required this.vcUrl, this.description});

  final String vcUrl;
  final String? description;

  void _enlarge(BuildContext context) {
    final c = context.mu.colors;
    unawaited(
      showDialog<void>(
        context: context,
        builder: (dialogContext) => Dialog(
          backgroundColor: c.onCobalt,
          insetPadding: const EdgeInsets.all(MuSpacing.space4),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(MuSpacing.space4),
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  child: CachedNetworkImage(
                    imageUrl: vcUrl,
                    fit: BoxFit.contain,
                    placeholder: (_, _) => const SizedBox(
                      height: 280,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: MuSpacing.space2,
                right: MuSpacing.space2,
                child: MuIconButton(
                  icon: LucideIcons.x,
                  tooltip: 'Close preview',
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final desc = description?.trim() ?? '';
    return Column(
      children: [
        Row(
          children: [
            Icon(
              LucideIcons.badgeCheck,
              size: MuSizes.iconMd,
              color: c.success,
            ),
            const SizedBox(width: MuSpacing.space2),
            Expanded(
              child: Text(
                'Issued. Tap the QR to enlarge or scan to add to your wallet.',
                style: mu.text.bodyStrong,
              ),
            ),
          ],
        ),
        const SizedBox(height: MuSpacing.space4),
        Semantics(
          button: true,
          image: true,
          label: 'Enlarge credential QR code',
          onTap: () => _enlarge(context),
          child: InkWell(
            onTap: () => _enlarge(context),
            borderRadius: BorderRadius.circular(MuRadii.card),
            child: Container(
              padding: const EdgeInsets.all(MuSpacing.space3),
              decoration: BoxDecoration(
                // QR codes scan best dark-on-white, in either theme.
                color: c.onCobalt,
                borderRadius: BorderRadius.circular(MuRadii.card),
                border: Border.all(color: c.line),
              ),
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CachedNetworkImage(
                    imageUrl: vcUrl,
                    width: 220,
                    height: 220,
                    placeholder: (_, _) =>
                        const SizedBox.square(dimension: 220),
                  ),
                  Container(
                    padding: const EdgeInsets.all(MuSpacing.space1),
                    decoration: BoxDecoration(
                      color: c.surface.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(MuRadii.round),
                    ),
                    child: Icon(LucideIcons.maximize2, size: 16, color: c.ink2),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (desc.isNotEmpty) ...[
          const SizedBox(height: MuSpacing.space4),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: mu.text.body.copyWith(color: c.ink2),
          ),
        ],
      ],
    );
  }
}
