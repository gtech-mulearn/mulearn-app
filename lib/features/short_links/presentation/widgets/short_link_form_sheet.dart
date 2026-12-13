import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_draft.dart';
import 'package:mulearn_app/features/short_links/presentation/providers/short_links_providers.dart';

/// What the short link form did.
enum ShortLinkFormOutcome { created, saved, deleted }

/// The form's result: what happened, and the link's short code.
typedef ShortLinkFormResult = ({ShortLinkFormOutcome outcome, String code});

/// The host of [url] ("forms.gle"), or the URL itself when it has none.
String linkHost(String url) {
  final host = Uri.tryParse(url)?.host ?? '';
  return host.isEmpty ? url : host.replaceFirst(RegExp(r'^www\.'), '');
}

/// Create a short link ([link] null) or edit one: its short code and the
/// long link it opens. Editing can also delete it.
class ShortLinkFormSheet extends ConsumerStatefulWidget {
  const ShortLinkFormSheet({this.link, this.onDeleted, super.key});

  final ShortLink? link;

  /// Runs when the link is deleted after the form was swiped away, which
  /// the delete doesn't wait for: the result is null then.
  final VoidCallback? onDeleted;

  /// Opens the form; resolves to what was done, or null when closed.
  static Future<ShortLinkFormResult?> show(
    BuildContext context, {
    ShortLink? link,
    VoidCallback? onDeleted,
  }) => showMuSheet<ShortLinkFormResult>(
    context,
    builder: (_) => ShortLinkFormSheet(link: link, onDeleted: onDeleted),
  );

  @override
  ConsumerState<ShortLinkFormSheet> createState() => _ShortLinkFormSheetState();
}

class _ShortLinkFormSheetState extends ConsumerState<ShortLinkFormSheet> {
  late final _title = TextEditingController(text: widget.link?.title ?? '');
  late final _code = TextEditingController(text: widget.link?.code ?? '');
  late final _longUrl = TextEditingController(text: widget.link?.longUrl ?? '');
  Map<ShortLinkField, String> _errors = const {};
  bool _busy = false;

  /// Saving, not deleting: a delete carries on if the sheet is swiped away.
  bool _saving = false;

  bool get _editing => widget.link != null;

  /// The backend's field names (`ShortenUrlsCreateUpdateSerializer`).
  static const _backendFields = {
    'title': ShortLinkField.title,
    'short_url': ShortLinkField.code,
    'long_url': ShortLinkField.longUrl,
  };

  @override
  void dispose() {
    _title.dispose();
    _code.dispose();
    _longUrl.dispose();
    super.dispose();
  }

  /// The backend's field error, in plainer words where it has a better one:
  /// a taken code comes back as "url shortener with this short url already
  /// exists." (DRF's unique check).
  static String _plain(ShortLinkField field, String message) =>
      field == ShortLinkField.code && message.contains('already exists')
      ? 'That short code is taken. Try another.'
      : message;

  /// A field changed: its error goes until the next try, so the same
  /// message can show again if it still applies.
  void _edited(ShortLinkField field) {
    if (_errors.containsKey(field)) {
      setState(() => _errors = {..._errors}..remove(field));
    }
  }

  Future<void> _save() async {
    final draft = ShortLinkDraft(
      title: _title.text,
      code: _code.text,
      longUrl: _longUrl.text,
    );
    final link = widget.link;
    final problems = draft.problems(
      checkTitle: link == null,
      checkCodeCharacters: link == null || draft.code.trim() != link.code,
    );
    if (problems.isNotEmpty) {
      setState(() => _errors = problems);
      return;
    }
    setState(() {
      _busy = _saving = true;
      _errors = const {};
    });
    final actions = ref.read(shortLinkActionsProvider.notifier);
    final error = link == null
        ? await actions.create(draft)
        : await actions.edit(link.id, draft);
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop<ShortLinkFormResult>((
        outcome: link == null
            ? ShortLinkFormOutcome.created
            : ShortLinkFormOutcome.saved,
        code: draft.code.trim(),
      ));
      return;
    }
    final fields = error is ApiException
        ? error.fieldErrors
        : const <String, List<String>>{};
    final errors = {
      for (final MapEntry(:key, :value) in fields.entries)
        if (_backendFields[key] case final field?)
          if (value.firstOrNull case final message?)
            field: _plain(field, message),
    };
    setState(() {
      _busy = _saving = false;
      _errors = errors;
    });
    // A field's own error says what to fix, right under it.
    if (errors.isEmpty) {
      MuToast.show(
        context,
        message: ApiException.messageFor(error),
        type: MuToastType.error,
      );
    }
  }

  Future<void> _delete() async {
    final link = widget.link!;
    final sure = await showMuConfirm(
      context,
      title: 'Delete this short link?',
      body:
          'People who open ${link.label} will no longer reach '
          '${linkHost(link.longUrl)}. Its click stats are deleted too. '
          "This can't be undone.",
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!sure || !mounted) return;
    setState(() => _busy = true);
    final onDeleted = widget.onDeleted;
    final error = await ref
        .read(shortLinkActionsProvider.notifier)
        .delete(link.id);
    if (!mounted) {
      if (error == null) onDeleted?.call();
      return;
    }
    if (error == null) {
      Navigator.of(context).pop<ShortLinkFormResult>((
        outcome: ShortLinkFormOutcome.deleted,
        code: link.code,
      ));
      return;
    }
    setState(() => _busy = false);
    MuToast.show(
      context,
      message: ApiException.messageFor(error),
      type: MuToastType.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final code = _code.text.trim();
    final old = widget.link?.code;
    final opens = 'Opens as ${shortLinkLabel(code.isEmpty ? '…' : code)}';
    final content = MuFormSheet(
      title: _editing ? 'Edit short link' : 'New short link',
      lead: _editing ? null : 'A mulearn.org/r/ link that opens a longer one.',
      action: MuButton(
        label: _editing ? 'Save changes' : 'Create link',
        block: true,
        loading: _busy,
        onPressed: _busy ? null : () => unawaited(_save()),
      ),
      children: [
        MuTextField(
          label: 'Title',
          controller: _title,
          hint: 'IG launch form',
          // The backend's edit ignores `title` (mulearnbackend#3517: the
          // serializer's update() sets only short_url and long_url), so an
          // existing link's title is shown read-only instead of offering a
          // change that would not be saved.
          readOnly: _editing,
          help: _editing ? "The title can't be changed yet." : null,
          error: _errors[ShortLinkField.title],
          maxLength: ShortLinkDraft.titleMax,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          onChanged: (_) => _edited(ShortLinkField.title),
        ),
        MuTextField(
          label: 'Short code',
          controller: _code,
          hint: 'ig-launch',
          help: old != null && code != old
              ? '$opens. ${shortLinkLabel(old)} will stop working.'
              : 'Letters, numbers, -, _ and /. $opens',
          error: _errors[ShortLinkField.code],
          maxLength: ShortLinkDraft.codeMax,
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.next,
          onChanged: (_) {
            // The help line shows the link as it will read.
            setState(() {});
            _edited(ShortLinkField.code);
          },
        ),
        MuTextField(
          label: 'Long link',
          controller: _longUrl,
          hint: 'https://…',
          help: 'Where the short link takes people.',
          error: _errors[ShortLinkField.longUrl],
          maxLength: ShortLinkDraft.longUrlMax,
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.done,
          onChanged: (_) => _edited(ShortLinkField.longUrl),
          onSubmitted: (_) {
            if (!_busy) unawaited(_save());
          },
        ),
        if (_editing)
          MuButton(
            label: 'Delete link',
            icon: LucideIcons.trash2,
            variant: MuButtonVariant.danger,
            block: true,
            onPressed: _busy ? null : () => unawaited(_delete()),
          ),
      ],
    );
    return MuDiscardGuard(
      controllers: [_title, _code, _longUrl],
      saving: _saving,
      busy: _busy,
      child: content,
    );
  }
}
