import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_links.dart';
import '../constants/app_strings.dart';
import '../theme/app_theme.dart';
import '../utils/launcher.dart';
import '../utils/responsive.dart';
import 'basics.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, this.onTop});
  final VoidCallback? onTop;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final mobile = Responsive.isMobile(context);
    final left = Text(
      '© ${DateTime.now().year} ${AppStrings.name}. ${AppStrings.footerBuilt}',
      style: AppText.small(context),
    );
    final right = Wrap(spacing: 18, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
      TextLink(AppStrings.contactGithub, onTap: () => Launcher.open(context, AppLinks.github), size: 14),
      TextLink(AppStrings.contactLinkedin, onTap: () => Launcher.open(context, AppLinks.linkedin), size: 14),
      TextLink(AppStrings.contactEmail, onTap: () => Launcher.open(context, AppLinks.mailto), size: 14, icon: null),
      if (onTop != null)
        IconButton(
          tooltip: AppStrings.backToTop,
          onPressed: onTop,
          icon: Icon(AppIcons.up, size: 18, color: c.ink),
        ),
    ]);
    return Container(
      decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line))),
      child: PageBox(
        top: 28,
        bottom: 28,
        child: mobile
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [left, const SizedBox(height: 12), right])
            : Row(children: [Expanded(child: left), right]),
      ),
    );
  }
}
