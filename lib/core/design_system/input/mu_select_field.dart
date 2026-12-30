import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/feedback/mu_sheet.dart';
import 'package:mulearn_app/core/design_system/input/mu_button.dart';
import 'package:mulearn_app/core/design_system/input/mu_field_chrome.dart';
import 'package:mulearn_app/core/design_system/input/mu_search_field.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// One choice in a [MuSelectField]: the value sent to the server and what
/// people read.
@immutable
class MuOption {
  /// An option.
  const MuOption(this.id, this.label);

  final String id;
  final String label;

  @override
  bool operator ==(Object other) =>
      other is MuOption && other.id == id && other.label == label;

  @override
  int get hashCode => Object.hash(id, label);
}

/// One page returned by a paginated multi-select search callback.
@immutable
class MuOptionPage {
  const MuOptionPage(this.items, {this.hasNext = false, this.nextCursor});

  final List<MuOption> items;
  final bool hasNext;
  final String? nextCursor;
}

/// The value a [MuSelectField] reports when the person picks "not listed":
/// the caller then shows a field for the name they type.
const String muOtherOptionValue = 'others';

/// A select (artifact TextField → Select): looks like a field, opens a
/// sheet with search instead of a dropdown, because the lists people pick
/// from (colleges, districts, companies) are long. Works in a [Form] via
/// [validator].
///
/// With [search], the sheet asks the server as the person types instead of
/// filtering [options] (for lists too long to download, like every college):
/// pass [selectedLabel] (kept from [onPicked]) so the field can name the
/// pick.
class MuSelectField extends StatelessWidget {
  /// A select field.
  const MuSelectField({
    required this.label,
    required this.options,
    required this.onChanged,
    this.value,
    this.hint = 'Select',
    this.help,
    this.error,
    this.validator,
    this.loading = false,
    this.enabled = true,
    this.allowOther = false,
    this.otherLabel = 'Not listed? Add it',
    this.otherValueLabel,
    this.search,
    this.selectedLabel,
    this.onPicked,
    super.key,
  });

  final String label;
  final List<MuOption> options;

  /// The chosen option's id, [muOtherOptionValue], or null.
  final String? value;

  /// The new id.
  final ValueChanged<String?> onChanged;

  /// Shown when nothing is chosen.
  final String hint;

  final String? help;

  /// An error from outside (the server).
  final String? error;

  final FormFieldValidator<String>? validator;

  /// Options still loading: a spinner, can't open.
  final bool loading;

  final bool enabled;

  /// Adds a "not listed" row at the end.
  final bool allowOther;
  final String otherLabel;

  /// What the field reads when "not listed" is chosen (the typed name).
  final String? otherValueLabel;

  /// Server search for the sheet (2+ characters, debounced); [options] is
  /// then unused.
  final Future<List<MuOption>> Function(String query)? search;

  /// The chosen option's name when it isn't in [options] (a [search] pick).
  final String? selectedLabel;

  /// The whole option picked (with its name), after [onChanged].
  final ValueChanged<MuOption>? onPicked;

  String? _labelFor(String? id) {
    if (id == null) return null;
    if (id == muOtherOptionValue) return otherValueLabel ?? otherLabel;
    for (final o in options) {
      if (o.id == id) return o.label;
    }
    return selectedLabel;
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;

    return FormField<String>(
      // Rebuild the field state when the value changes from outside.
      key: ValueKey('mu-select-$label-$value'),
      initialValue: value,
      validator: validator,
      builder: (field) {
        final chosen = _labelFor(field.value);
        final canOpen = enabled && !loading;
        final problem = error ?? field.errorText;

        Future<void> open() async {
          FocusManager.instance.primaryFocus?.unfocus();
          final picked = await _keepField(
            context,
            showMuSheet<MuOption>(
              context,
              builder: (_) => _SelectSheet(
                title: label,
                options: options,
                selected: field.value,
                allowOther: allowOther,
                otherLabel: otherLabel,
                search: search,
              ),
            ),
          );
          if (picked == null || !context.mounted) return;
          // Not mounted once the value changed behind the sheet (see key).
          if (field.mounted) field.didChange(picked.id);
          onChanged(picked.id);
          onPicked?.call(picked);
        }

        return _FieldSemantics(
          label: label,
          shown: chosen ?? hint,
          error: problem,
          onTap: canOpen ? open : null,
          child: _KeyboardFocus(
            onActivate: canOpen ? open : null,
            builder: ({required focused}) => MuFieldChrome(
              label: label,
              focused: focused,
              help: help,
              error: problem,
              enabled: enabled,
              onTap: canOpen ? open : null,
              trailing: SizedBox.square(
                dimension: MuSizes.touchMin,
                child: Center(
                  child: loading
                      ? SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: c.ink3,
                          ),
                        )
                      : Icon(LucideIcons.chevronDown, size: 20, color: c.ink3),
                ),
              ),
              child: Text(
                chosen ?? hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: mu.text.body.copyWith(
                  fontSize: 16,
                  color: chosen == null ? c.ink3 : c.ink,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Waits for the [sheet] opened by the field at [context], which is kept
/// until then. A lazy list drops what scrolls out of view, the keyboard can
/// push the field that far, and what is picked would have nowhere to go.
Future<T?> _keepField<T>(BuildContext context, Future<T?> sheet) async {
  final handle = KeepAliveHandle();
  KeepAliveNotification(handle).dispatch(context);
  try {
    return await sheet;
  } finally {
    handle.dispose();
  }
}

/// A select field to a screen reader: one button that reads its label, what
/// it shows, then its error. The frame's own error is excluded with the rest,
/// so the field itself is announced when an error appears.
class _FieldSemantics extends StatelessWidget {
  const _FieldSemantics({
    required this.label,
    required this.shown,
    required this.error,
    required this.onTap,
    required this.child,
  });

  final String label;
  final String shown;
  final String? error;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final problem = error ?? '';
    return Semantics(
      button: true,
      liveRegion: problem.isNotEmpty,
      label: [label, shown, if (problem.isNotEmpty) problem].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: child,
    );
  }
}

/// Lets a keyboard reach a select field: Tab focuses it, Enter or Space
/// opens it, and [builder] draws it focused while a keyboard is on it.
class _KeyboardFocus extends StatefulWidget {
  const _KeyboardFocus({required this.onActivate, required this.builder});

  final VoidCallback? onActivate;
  final Widget Function({required bool focused}) builder;

  @override
  State<_KeyboardFocus> createState() => _KeyboardFocusState();
}

class _KeyboardFocusState extends State<_KeyboardFocus> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      enabled: widget.onActivate != null,
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onActivate?.call(),
        ),
      },
      child: widget.builder(focused: _focused),
    );
  }
}

class _SelectSheet extends StatefulWidget {
  const _SelectSheet({
    required this.title,
    required this.options,
    required this.selected,
    required this.allowOther,
    required this.otherLabel,
    this.search,
  });

  final String title;
  final List<MuOption> options;
  final String? selected;
  final bool allowOther;
  final String otherLabel;
  final Future<List<MuOption>> Function(String query)? search;

  @override
  State<_SelectSheet> createState() => _SelectSheetState();
}

class _SelectSheetState extends State<_SelectSheet> {
  String _query = '';

  // Server search (widget.search): the latest results, for _searched.
  Timer? _debounce;
  String _searched = '';
  List<MuOption> _found = const [];
  bool _searching = false;
  Object? _searchError;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onQuery(String v) {
    setState(() => _query = v);
    final search = widget.search;
    if (search == null) return;
    _debounce?.cancel();
    final q = v.trim();
    if (q.length < 2) {
      setState(() {
        _searched = '';
        _found = const [];
        _searching = false;
        _searchError = null;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      if (q == _searched) return;
      setState(() {
        _searching = true;
        _searchError = null;
      });
      try {
        final found = await search(q);
        // A reply to an older query loses to the newer one.
        if (!mounted || _query.trim() != q) return;
        setState(() {
          _searched = q;
          _found = found;
          _searching = false;
        });
      } on Object catch (e) {
        if (!mounted || _query.trim() != q) return;
        setState(() {
          _searching = false;
          _searchError = e;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final remote = widget.search != null;
    final q = _query.trim().toLowerCase();
    final shown = remote
        ? _found
        : q.isEmpty
        ? widget.options
        : widget.options
              .where((o) => o.label.toLowerCase().contains(q))
              .toList();
    final searchable = remote || widget.options.length > 7;
    // In search mode, what to say instead of rows.
    final note = !remote
        ? (shown.isEmpty
              ? (q.isEmpty
                    ? 'Nothing listed yet.'
                    : 'Nothing matches "${_query.trim()}".')
              : null)
        : _query.trim().length < 2
        ? 'Type at least 2 letters to search.'
        : _searchError != null
        ? "Couldn't search. Check your connection and try again."
        : _searching && _found.isEmpty
        ? 'Searching…'
        : shown.isEmpty && _searched.isNotEmpty
        ? 'Nothing matches "${_query.trim()}".'
        : null;

    Widget row(String id, String text, {IconData? icon}) {
      final on = widget.selected == id;
      return Semantics(
        button: true,
        selected: on,
        label: text,
        excludeSemantics: true,
        onTap: () => Navigator.of(context).pop(MuOption(id, text)),
        child: InkWell(
          onTap: () => Navigator.of(context).pop(MuOption(id, text)),
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(
              horizontal: MuSpacing.space5,
              vertical: MuSpacing.space2,
            ),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, size: MuSizes.iconSm, color: c.cobaltText),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Text(
                    text,
                    style: mu.text.body.copyWith(
                      fontSize: 16,
                      color: icon != null ? c.cobaltText : c.ink,
                      fontWeight: on ? FontWeight.w700 : null,
                    ),
                  ),
                ),
                if (on) Icon(LucideIcons.check, size: 20, color: c.cobalt),
              ],
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * (searchable ? 0.78 : 0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              0,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: Text(widget.title, style: mu.text.title2),
          ),
          if (searchable)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                MuSpacing.space5,
                0,
                MuSpacing.space5,
                MuSpacing.space2,
              ),
              child: MuSearchField(
                hint: 'Search ${widget.title.toLowerCase()}',
                autofocus: remote,
                onChanged: _onQuery,
              ),
            ),
          // Built as it scrolls: an option list can run to thousands.
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(
                bottom:
                    MuSpacing.space5 + MediaQuery.viewInsetsOf(context).bottom,
              ),
              itemCount:
                  (note != null ? 1 : shown.length) +
                  (widget.allowOther ? 1 : 0),
              itemBuilder: (context, i) {
                if (note != null && i == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(MuSpacing.space5),
                    child: Text(
                      note,
                      style: mu.text.body.copyWith(color: c.ink3),
                    ),
                  );
                }
                final o = note != null ? null : shown.elementAtOrNull(i);
                if (o != null) return row(o.id, o.label);
                return row(
                  muOtherOptionValue,
                  widget.otherLabel,
                  icon: LucideIcons.plus,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Searchable multi-select field backed by the same sheet language as
/// [MuSelectField]. Supports fixed [options] filtered locally, single-shot
/// [search], or paginated server search via [searchPaged].
class MuMultiSelectField extends StatelessWidget {
  const MuMultiSelectField({
    required this.label,
    required this.selected,
    required this.onChanged,
    this.options = const [],
    this.search,
    this.searchPaged,
    this.hint = 'Search and select',
    this.searchHint,
    this.help,
    this.error,
    this.loading = false,
    this.enabled = true,
    super.key,
  });

  final String label;
  final List<MuOption> selected;
  final ValueChanged<List<MuOption>> onChanged;
  final List<MuOption> options;
  final Future<List<MuOption>> Function(String query)? search;
  final Future<MuOptionPage> Function(
    String query,
    int pageIndex,
    String? after,
  )?
  searchPaged;
  final String hint;
  final String? searchHint;
  final String? help;
  final String? error;
  final bool loading;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final canOpen = enabled && !loading;

    Future<void> open() async {
      FocusManager.instance.primaryFocus?.unfocus();
      final result = await _keepField(
        context,
        showMuSheet<List<MuOption>>(
          context,
          builder: (_) => _MultiSelectSheet(
            title: label,
            options: options,
            initialSelected: selected,
            searchHint: searchHint ?? 'Search ${label.toLowerCase()}',
            search: search,
            searchPaged: searchPaged,
          ),
        ),
      );
      if (result != null && context.mounted) onChanged(result);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FieldSemantics(
          label: label,
          shown: '${selected.length} selected',
          error: error,
          onTap: canOpen ? open : null,
          child: _KeyboardFocus(
            onActivate: canOpen ? open : null,
            builder: ({required focused}) => MuFieldChrome(
              label: label,
              focused: focused,
              help: help,
              error: error,
              enabled: enabled,
              onTap: canOpen ? open : null,
              trailing: SizedBox.square(
                dimension: MuSizes.touchMin,
                child: Center(
                  child: loading
                      ? SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: c.ink3,
                          ),
                        )
                      : Icon(LucideIcons.chevronDown, size: 20, color: c.ink3),
                ),
              ),
              child: Text(
                selected.isEmpty ? hint : '${selected.length} selected',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: mu.text.body.copyWith(
                  fontSize: 16,
                  color: selected.isEmpty ? c.ink3 : c.ink,
                ),
              ),
            ),
          ),
        ),
        if (selected.isNotEmpty) ...[
          const SizedBox(height: MuSpacing.space2),
          Wrap(
            spacing: MuSpacing.space2,
            runSpacing: MuSpacing.space2,
            children: [
              for (final o in selected)
                Container(
                  padding: const EdgeInsets.only(left: MuSpacing.space3),
                  decoration: BoxDecoration(
                    color: c.cobaltTint,
                    borderRadius: BorderRadius.circular(MuRadii.round),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          o.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: mu.text.label.copyWith(color: c.cobaltText),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Remove ${o.label}',
                        icon: Icon(
                          LucideIcons.x,
                          size: MuSizes.iconSm,
                          color: c.cobaltText,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(
                          width: MuSizes.touchMin,
                          height: MuSizes.touchMin,
                        ),
                        onPressed: enabled
                            ? () => onChanged(
                                selected.where((s) => s.id != o.id).toList(),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _MultiSelectSheet extends StatefulWidget {
  const _MultiSelectSheet({
    required this.title,
    required this.options,
    required this.initialSelected,
    required this.searchHint,
    this.search,
    this.searchPaged,
  });

  final String title;
  final List<MuOption> options;
  final List<MuOption> initialSelected;
  final String searchHint;
  final Future<List<MuOption>> Function(String query)? search;
  final Future<MuOptionPage> Function(
    String query,
    int pageIndex,
    String? after,
  )?
  searchPaged;

  @override
  State<_MultiSelectSheet> createState() => _MultiSelectSheetState();
}

class _MultiSelectSheetState extends State<_MultiSelectSheet> {
  late List<MuOption> _picked;
  final _scrollCtrl = ScrollController();
  String _query = '';
  Timer? _debounce;
  String _searched = '';
  List<MuOption> _found = const [];
  bool _searching = false;
  bool _loadingMore = false;
  bool _hasNext = false;
  int _pageIndex = 1;
  String? _nextCursor;
  Object? _searchError;

  /// The last next-page request failed (the rows shown are still valid).
  Object? _loadMoreError;
  int _requestToken = 0;

  @override
  void initState() {
    super.initState();
    _picked = List.of(widget.initialSelected);
    _scrollCtrl.addListener(_onScroll);
    if (widget.searchPaged != null) {
      unawaited(_fetchPage(query: '', pageIndex: 1, reset: true));
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (widget.searchPaged == null ||
        _searching ||
        _loadingMore ||
        !_hasNext ||
        !_scrollCtrl.hasClients) {
      return;
    }
    // After a failed page, wait for Try again rather than retrying on every
    // scroll.
    if (_loadMoreError != null) return;
    if (_scrollCtrl.position.extentAfter < 160) _loadMore();
  }

  /// The next page of the results on screen. Pages belong to the query that
  /// produced them ([_searched]); while a newer query is waiting for its
  /// first page, nothing more is loaded for the old one.
  void _loadMore() {
    if (_searching || _loadingMore || !_hasNext) return;
    if (_query.trim() != _searched) return;
    unawaited(
      _fetchPage(
        query: _searched,
        pageIndex: _pageIndex + 1,
        after: _nextCursor,
        reset: false,
      ),
    );
  }

  /// Runs the current search again after it failed.
  void _retrySearch() {
    final q = _query.trim();
    if (widget.searchPaged != null) {
      unawaited(_fetchPage(query: q, pageIndex: 1, reset: true));
    } else {
      _searched = '';
      _onQuery(_query);
    }
  }

  Future<void> _fetchPage({
    required String query,
    required int pageIndex,
    required bool reset,
    String? after,
  }) async {
    final fetcher = widget.searchPaged;
    if (fetcher == null) return;
    final token = ++_requestToken;
    setState(() {
      if (reset) {
        _searching = true;
        _searchError = null;
      } else {
        _loadingMore = true;
      }
      _loadMoreError = null;
    });
    try {
      final page = await fetcher(query, pageIndex, after);
      if (!mounted || token != _requestToken) return;
      setState(() {
        _searched = query;
        _pageIndex = pageIndex;
        _hasNext = page.hasNext;
        _nextCursor = page.nextCursor;
        if (reset) {
          _found = page.items;
        } else {
          final seen = {for (final o in _found) o.id};
          _found = [
            ..._found,
            for (final o in page.items)
              if (seen.add(o.id)) o,
          ];
        }
        _searching = false;
        _loadingMore = false;
      });
    } on Object catch (e) {
      if (!mounted || token != _requestToken) return;
      setState(() {
        _searching = false;
        _loadingMore = false;
        if (reset) {
          _searchError = e;
        } else {
          _loadMoreError = e;
        }
      });
    }
  }

  void _toggle(MuOption option) {
    final exists = _picked.any((o) => o.id == option.id);
    setState(() {
      _picked = exists
          ? _picked.where((o) => o.id != option.id).toList()
          : [..._picked, option];
    });
  }

  void _onQuery(String v) {
    setState(() => _query = v);
    final paged = widget.searchPaged;
    if (paged != null) {
      // Whatever is still on its way belongs to the old text: drop it, so a
      // late reply can't replace the list for what is typed now.
      setState(() {
        _requestToken++;
        _searching = false;
        _loadingMore = false;
      });
      _debounce?.cancel();
      final q = v.trim();
      _debounce = Timer(const Duration(milliseconds: 300), () {
        if (!mounted || (q == _searched && _found.isNotEmpty)) return;
        unawaited(_fetchPage(query: q, pageIndex: 1, reset: true));
      });
      return;
    }

    final search = widget.search;
    if (search == null) return;
    _debounce?.cancel();
    final q = v.trim();
    if (q.length < 2) {
      setState(() {
        _searched = '';
        _found = const [];
        _searching = false;
        _searchError = null;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      if (q == _searched) return;
      setState(() {
        _searching = true;
        _searchError = null;
      });
      try {
        final found = await search(q);
        if (!mounted || _query.trim() != q) return;
        setState(() {
          _searched = q;
          _found = found;
          _searching = false;
        });
      } on Object catch (e) {
        if (!mounted || _query.trim() != q) return;
        setState(() {
          _searching = false;
          _searchError = e;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final isPaged = widget.searchPaged != null;
    final remote = isPaged || widget.search != null;
    final trimmed = _query.trim();
    final q = trimmed.toLowerCase();
    final useInitialRemote =
        !isPaged && remote && trimmed.isEmpty && widget.options.isNotEmpty;
    // Rows belong to the text that fetched them ([_searched]). While newer
    // text waits for its own, none are offered: they'd be picked from the
    // wrong search. Back at that text, they show again at once.
    final pending = remote && !useInitialRemote && trimmed != _searched;
    final shown = pending
        ? const <MuOption>[]
        : isPaged
        ? _found
        : remote
        ? (useInitialRemote ? widget.options : _found)
        : q.isEmpty
        ? widget.options
        : widget.options
              .where(
                (o) =>
                    o.label.toLowerCase().contains(q) ||
                    o.id.toLowerCase().contains(q),
              )
              .toList();

    final note = !remote
        ? (shown.isEmpty
              ? (q.isEmpty
                    ? 'Nothing listed yet.'
                    : 'Nothing matches "$trimmed".')
              : null)
        : useInitialRemote
        ? null
        : !isPaged && trimmed.length < 2
        ? 'Type at least 2 letters to search.'
        // A failed search shows its failure even when the rows of an
        // earlier query are still loaded: those rows aren't for this text.
        : _searchError != null && (shown.isEmpty || trimmed != _searched)
        ? "Couldn't search. Check your connection and try again."
        : pending || (_searching && _found.isEmpty)
        ? 'Searching…'
        : shown.isEmpty
        ? (trimmed.isEmpty
              ? 'Nothing listed yet.'
              : 'Nothing matches "$trimmed".')
        : null;

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.78,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              0,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: Row(
              children: [
                Expanded(child: Text(widget.title, style: mu.text.title2)),
                if (_picked.isNotEmpty)
                  Text(
                    '${_picked.length} selected',
                    style: mu.text.label.copyWith(color: c.cobaltText),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              0,
              MuSpacing.space5,
              MuSpacing.space2,
            ),
            child: MuSearchField(
              hint: widget.searchHint,
              autofocus: widget.searchPaged == null && remote,
              onChanged: _onQuery,
            ),
          ),
          Expanded(
            child: note != null
                ? Padding(
                    padding: const EdgeInsets.all(MuSpacing.space5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(note, style: mu.text.body.copyWith(color: c.ink3)),
                        if (_searchError != null && remote) ...[
                          const SizedBox(height: MuSpacing.space3),
                          MuButton(
                            label: 'Try again',
                            variant: MuButtonVariant.outline,
                            size: MuButtonSize.small,
                            onPressed: _retrySearch,
                          ),
                        ],
                      ],
                    ),
                  )
                : ListView.builder(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.only(bottom: MuSpacing.space3),
                    itemCount: shown.length + (_hasNext ? 1 : 0),
                    itemBuilder: (_, i) {
                      if (i >= shown.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: MuSpacing.space5,
                            vertical: MuSpacing.space2,
                          ),
                          child: Center(
                            child: _loadingMore
                                ? const Padding(
                                    padding: EdgeInsets.all(MuSpacing.space2),
                                    child: CircularProgressIndicator(),
                                  )
                                : Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (_loadMoreError != null)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: MuSpacing.space1,
                                          ),
                                          child: Text(
                                            "Couldn't load more.",
                                            style: mu.text.caption.copyWith(
                                              color: c.danger,
                                            ),
                                          ),
                                        ),
                                      MuButton(
                                        label: _loadMoreError != null
                                            ? 'Try again'
                                            : 'Load more',
                                        variant: MuButtonVariant.ghost,
                                        size: MuButtonSize.small,
                                        onPressed: _loadMore,
                                      ),
                                    ],
                                  ),
                          ),
                        );
                      }
                      final o = shown[i];
                      final on = _picked.any((s) => s.id == o.id);
                      return Semantics(
                        button: true,
                        selected: on,
                        label: o.label,
                        excludeSemantics: true,
                        onTap: () => _toggle(o),
                        child: InkWell(
                          onTap: () => _toggle(o),
                          child: Container(
                            constraints: const BoxConstraints(minHeight: 52),
                            padding: const EdgeInsets.symmetric(
                              horizontal: MuSpacing.space5,
                              vertical: MuSpacing.space2,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    o.label,
                                    style: mu.text.body.copyWith(
                                      fontSize: 16,
                                      fontWeight: on ? FontWeight.w700 : null,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: MuSpacing.space3),
                                Icon(
                                  on
                                      ? LucideIcons.checkSquare
                                      : LucideIcons.square,
                                  size: 20,
                                  color: on ? c.cobalt : c.ink3,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              MuSpacing.space4 + MediaQuery.paddingOf(context).bottom,
            ),
            child: MuButton(
              label: _picked.isEmpty
                  ? 'Done'
                  : 'Done (${_picked.length} selected)',
              block: true,
              onPressed: () => Navigator.of(context).pop(_picked),
            ),
          ),
        ],
      ),
    );
  }
}
