import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_links.dart';
import '../constants/app_strings.dart';

abstract final class Launcher {
  static Future<void> open(BuildContext context, String url) async {
    // Relative links like '/resume.pdf' only exist on the website.
    // In the Android/iOS app, point them at the live site instead.
    if (url.startsWith('/') && !kIsWeb) {
      if (AppLinks.siteUrl == null) {
        toast(context, AppStrings.resumeOnWebsite);
        return;
      }
      url = '${AppLinks.siteUrl}$url';
    }

    final uri = Uri.parse(url);
    final isWeb = uri.scheme == 'http' || uri.scheme == 'https' || url.startsWith('/');
    bool ok;
    try {
      ok = await launchUrl(
        uri,
        mode: isWeb ? LaunchMode.externalApplication : LaunchMode.platformDefault,
        webOnlyWindowName: isWeb ? '_blank' : '_self',
      );
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) toast(context, AppStrings.couldNotOpen);
  }

  static Future<void> copy(BuildContext context, String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) toast(context, AppStrings.copied);
  }

  static void toast(BuildContext context, String msg) {
    final wide = MediaQuery.sizeOf(context).width > 500;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(msg),
        width: wide ? 380 : null,
        margin: wide ? null : const EdgeInsets.fromLTRB(16, 0, 16, 16),
      ));
  }
}
