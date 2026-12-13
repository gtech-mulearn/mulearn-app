import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher_draft.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/voucher_field.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/providers/karma_vouchers_providers.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/voucher_labels.dart';

/// Issue a voucher ([voucher] null) or edit an unclaimed one: the member
/// (muid or email), the task's hashtag, the karma, and the month and week.
/// The backend's field errors show under the fields they belong to. An edit
/// sends only what changed.
class KarmaVoucherForm extends ConsumerStatefulWidget {
  const KarmaVoucherForm({this.voucher, super.key});

  final KarmaVoucher? voucher;

  /// Opens the form; resolves to the saved voucher, or null when closed
  /// without saving.
  static Future<KarmaVoucher?> show(
    BuildContext context, {
    KarmaVoucher? voucher,
  }) => showMuSheet<KarmaVoucher>(
    context,
    builder: (_) => KarmaVoucherForm(voucher: voucher),
  );

  @override
  ConsumerState<KarmaVoucherForm> createState() => _KarmaVoucherFormState();
}

class _KarmaVoucherFormState extends ConsumerState<KarmaVoucherForm> {
  final _formKey = GlobalKey<FormState>();
  late final KarmaVoucherDraft _start = _initial();
  late final _member = TextEditingController(text: _start.member);
  late final _hashtag = TextEditingController(text: _start.hashtag);
  late final _karma = TextEditingController(
    text: _start.karma == null ? '' : '${_start.karma}',
  );
  late String? _month = _start.month;
  late String? _week = _start.week;
  Map<VoucherField, String> _serverErrors = const {};
  bool _busy = false;

  bool get _editing => widget.voucher != null;

  /// The voucher as it is, or a blank one for this month and week.
  KarmaVoucherDraft _initial() {
    if (widget.voucher case final voucher?) {
      return KarmaVoucherDraft.of(voucher);
    }
    final now = ref.read(clockProvider)().toLocal();
    return KarmaVoucherDraft(
      member: '',
      hashtag: '',
      karma: null,
      month: voucherMonths[now.month - 1],
      week: voucherWeeks[((now.day - 1) ~/ 7).clamp(0, 4)],
    );
  }

  KarmaVoucherDraft get _draft => KarmaVoucherDraft(
    member: _member.text,
    hashtag: _hashtag.text,
    karma: int.tryParse(_karma.text.trim()),
    month: _month,
    week: _week,
  );

  /// The fields to check and send: all of them for a new voucher, only the
  /// changed ones for an edit.
  Set<VoucherField> get _fields => switch (widget.voucher) {
    final voucher? => _draft.changesFrom(voucher),
    null => VoucherField.values.toSet(),
  };

  String? _check(VoucherField field) =>
      _fields.contains(field) ? _draft.problems([field])[field] : null;

  void _edited(VoucherField field) {
    if (_serverErrors.containsKey(field)) {
      setState(() => _serverErrors = {..._serverErrors}..remove(field));
    }
  }

  @override
  void dispose() {
    _member.dispose();
    _hashtag.dispose();
    _karma.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final voucher = widget.voucher;
    final fields = _fields;
    if (voucher != null && fields.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _busy = true;
      _serverErrors = const {};
    });
    final actions = ref.read(karmaVoucherActionsProvider.notifier);
    try {
      final saved = voucher == null
          ? await actions.issue(_draft)
          : await actions.edit(voucher.id, _draft, fields);
      if (!mounted) return;
      MuToast.show(
        context,
        message: voucher == null ? 'Voucher issued' : 'Voucher updated',
        type: MuToastType.success,
      );
      Navigator.of(context).pop(saved);
    } on Object catch (e) {
      if (!mounted) return;
      final errors = <VoucherField, String>{
        if (e is ApiException)
          for (final field in VoucherField.values)
            if (e.errorFor(field.name) case final message?) field: message,
      };
      setState(() {
        _busy = false;
        _serverErrors = errors;
      });
      MuToast.show(
        context,
        message: errors.isEmpty
            ? ApiException.messageFor(e)
            : 'Check the details and try again.',
        type: MuToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = Form(
      key: _formKey,
      child: MuFormSheet(
        title: _editing ? 'Edit voucher' : 'Issue a voucher',
        lead: _editing
            ? "Saving doesn't email the member again."
            : 'The member gets the voucher by email and claims the karma '
                  'with its code.',
        action: MuButton(
          label: _editing ? 'Save voucher' : 'Issue voucher',
          block: true,
          loading: _busy,
          loadingLabel: _editing ? 'Saving' : 'Issuing',
          onPressed: _busy ? null : _save,
        ),
        children: [
          MuTextField(
            label: 'Member',
            controller: _member,
            hint: 'muid or email',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            error: _serverErrors[VoucherField.member],
            validator: (_) => _check(VoucherField.member),
            onChanged: (_) => _edited(VoucherField.member),
          ),
          MuTextField(
            label: 'Task hashtag',
            controller: _hashtag,
            hint: '#task-hashtag',
            help: 'Exactly as it is on the task',
            textInputAction: TextInputAction.next,
            error: _serverErrors[VoucherField.hashtag],
            validator: (_) => _check(VoucherField.hashtag),
            onChanged: (_) => _edited(VoucherField.hashtag),
          ),
          MuTextField(
            label: 'Karma',
            controller: _karma,
            hint: '200',
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              // The database column is a 32-bit integer.
              LengthLimitingTextInputFormatter(7),
            ],
            error: _serverErrors[VoucherField.karma],
            validator: (_) => _check(VoucherField.karma),
            onChanged: (_) => _edited(VoucherField.karma),
          ),
          MuSelectField(
            label: 'Month',
            hint: 'Pick a month',
            options: [for (final m in voucherMonths) MuOption(m, m)],
            value: _month,
            error: _serverErrors[VoucherField.month],
            validator: (_) => _check(VoucherField.month),
            onChanged: (v) {
              setState(() => _month = v);
              _edited(VoucherField.month);
            },
          ),
          MuSelectField(
            label: 'Week',
            hint: 'Pick a week',
            options: [
              for (final w in voucherWeeks) MuOption(w, voucherWeekLabel(w)),
            ],
            value: _week,
            error: _serverErrors[VoucherField.week],
            validator: (_) => _check(VoucherField.week),
            onChanged: (v) {
              setState(() => _week = v);
              _edited(VoucherField.week);
            },
          ),
        ],
      ),
    );
    return MuDiscardGuard(
      controllers: [_member, _hashtag, _karma],
      dirty: _month != _start.month || _week != _start.week,
      saving: _busy,
      child: content,
    );
  }
}
