import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';
import 'package:mulearn_app/features/admin_members/presentation/providers/admin_members_providers.dart';

/// Gives a member one role (`roles/user-role/` POST). [options] are the
/// roles that can be added here: the catalogue less the roles that
/// `offeredInAddRole` turns away (those with their own flow, Suspended and
/// the roles of one interest group) and the roles the member already holds,
/// verified or not.
class AddRoleSheet extends ConsumerStatefulWidget {
  const AddRoleSheet({required this.member, required this.options, super.key});

  final AdminMember member;
  final List<AdminRole> options;

  static Future<void> show(
    BuildContext context, {
    required AdminMember member,
    required List<AdminRole> options,
  }) => showMuSheet<void>(
    context,
    builder: (_) => AddRoleSheet(member: member, options: options),
  );

  @override
  ConsumerState<AddRoleSheet> createState() => _AddRoleSheetState();
}

class _AddRoleSheetState extends ConsumerState<AddRoleSheet> {
  final _formKey = GlobalKey<FormState>();
  String? _roleId;
  bool _busy = false;

  Future<void> _add() async {
    final roleId = _roleId;
    if (!(_formKey.currentState?.validate() ?? false) || roleId == null) {
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(adminMemberRoleActionsProvider.notifier)
          .add(userId: widget.member.id, roleId: roleId);
      if (!mounted) return;
      MuToast.show(context, message: 'Role added', type: MuToastType.success);
      Navigator.of(context).pop();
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
    final options = widget.options;
    return Form(
      key: _formKey,
      child: MuFormSheet(
        title: 'Add a role',
        lead: '${widget.member.displayName} gets it straight away.',
        action: MuButton(
          label: 'Add role',
          block: true,
          loading: _busy,
          onPressed: _busy || options.isEmpty ? null : _add,
        ),
        children: [
          if (options.isEmpty)
            Text(
              'They already have every role that can be added here.',
              style: context.mu.text.body,
            )
          else
            MuSelectField(
              label: 'Role',
              hint: 'Pick a role',
              options: [for (final r in options) MuOption(r.id, r.title)],
              value: _roleId,
              enabled: !_busy,
              onChanged: (v) => setState(() => _roleId = v),
              validator: (_) => _roleId == null ? 'Pick a role.' : null,
            ),
        ],
      ),
    );
  }
}
