import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';

/// Puts `https://mulearn.org/r/<code>` on the clipboard and says so.
Future<void> copyShortLink(BuildContext context, String code) async {
  await Clipboard.setData(ClipboardData(text: shortLinkUrl(code)));
  if (context.mounted) {
    MuToast.show(context, message: 'Link copied', type: MuToastType.success);
  }
}
