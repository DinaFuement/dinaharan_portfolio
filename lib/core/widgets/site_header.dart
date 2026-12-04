import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../app.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_images.dart';
import '../constants/app_links.dart';
import '../constants/app_strings.dart';
import '../theme/app_theme.dart';
import '../utils/launcher.dart';
import '../utils/responsive.dart';
import 'basics.dart';

class NavItem {
  const NavItem(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

/// App bar used on every page.
/// - Real [AppBar], so it sits below the status bar on Android/iOS and
///   sets the status-bar icon colour for light/dark.
/// - [onBack] set → shows a back arrow (project pages).
/// - Desktop/tablet: inline links. Phone: menu button that opens [SiteDrawer]
///   (only if the Scaffold has an endDrawer).
class SiteHeader extends StatelessWidget implements PreferredSizeWidget {
  const SiteHeader({
    super.key,
    required this.onLogo,
    this.items = const [],
    this.onBack,
  });

  final VoidCallback onLogo;
  final List<NavItem> items;
  final VoidCallback? onBack;

  static const double height = 64;

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final mobile = Responsive.isMobile(context);

    return AppBar(
      toolbarHeight: height,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: c.paper,
      surfaceTintColor: AppColors.white.withValues(alpha: 0),
      systemOverlayStyle: context.isDark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      shape: Border(bottom: BorderSide(color: c.line)),
      title: PageBox(
        child: Row(children: [
          if (onBack != null) ...[
            Transform.translate(
              offset: const Offset(-8, 0),
              child: IconButton(
                tooltip: AppStrings.back,
                onPressed: onBack,
                icon: Icon(AppIcons.back, color: c.ink),
              ),
            ),
          ],
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: onLogo,
                  child: Text(
                    mobile ? AppStrings.shortName : AppStrings.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.fraunces(
                      fontSize: mobile ? 18 : 19,
                      fontWeight: FontWeight.w600,
                      color: c.ink,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (!mobile) ...[
            for (final it in items)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: _HeaderLink(it.label, it.onTap),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: _HeaderLink(AppStrings.navResume,
                  () => Launcher.open(context, AppLinks.resume)),
            ),
            // const SizedBox(width: 6),
          ],
          const ThemeToggle(),
        ]),
      ),
    );
  }
}

/// Side drawer for phones (replaces the old bottom sheet).
class SiteDrawer extends StatelessWidget {
  const SiteDrawer({super.key, required this.items});
  final List<NavItem> items;

  void _tap(BuildContext context, VoidCallback action) {
    Navigator.of(context).pop(); // close drawer first
    Future.delayed(const Duration(milliseconds: 250), action);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final w = MediaQuery.sizeOf(context).width;

    // The drawer starts BELOW the status bar, so the clock, battery and signal
    // icons are never covered. viewPadding is the real bar size on every phone.
    final inset = MediaQuery.viewPaddingOf(context);

    return Padding(
      padding: EdgeInsets.only(top: inset.top),
      child: Drawer(
        width: w * .84 > 340 ? 340 : w * .84,
        backgroundColor: c.paper,
        surfaceTintColor: AppColors.white.withValues(alpha: 0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(left: Radius.circular(20)),
        ),
        child: LayoutBuilder(builder: (context, box) {
          // Scrolls on short screens, so nothing overflows.
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20, 16, 12, inset.bottom + 20),
            child: ConstrainedBox(
              constraints:
                  BoxConstraints(minHeight: box.maxHeight - inset.bottom - 36),
              child: IntrinsicHeight(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Profile header
                      Row(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(AppImages.logo,
                              width: 48, height: 48),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(AppStrings.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppText.title(context, 15.5)),
                                const SizedBox(height: 2),
                                Text(AppStrings.role,
                                    style: AppText.small(context, 13)),
                              ]),
                        ),
                        IconButton(
                          tooltip: AppStrings.close,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(AppIcons.close, color: c.ink),
                        ),
                      ]),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Divider(height: 1, color: c.line),
                      ),
                      const SizedBox(height: 12),

                      // Navigation
                      for (final it in items)
                        _DrawerTile(
                            label: it.label,
                            icon: it.icon,
                            onTap: () => _tap(context, it.onTap)),
                      _DrawerTile(
                        label: AppStrings.navResume,
                        icon: AppIcons.resume,
                        trailing: AppIcons.outward,
                        onTap: () => _tap(context,
                            () => Launcher.open(context, AppLinks.resume)),
                      ),

                      const Spacer(),
                      const SizedBox(height: 20),

                      // Quick contact
                      Text(AppStrings.drawerContact,
                          style: AppText.small(context, 13)),
                      const SizedBox(height: 10),
                      Row(children: [
                        _RoundIcon(AppIcons.email, AppStrings.contactEmail,
                            () => Launcher.open(context, AppLinks.mailto)),
                        const SizedBox(width: 10),
                        _RoundIcon(
                            AppIcons.whatsapp,
                            AppStrings.contactWhatsapp,
                            () => Launcher.open(context, AppLinks.whatsapp)),
                        const SizedBox(width: 10),
                        _RoundIcon(
                            AppIcons.linkedin,
                            AppStrings.contactLinkedin,
                            () => Launcher.open(context, AppLinks.linkedin)),
                        const SizedBox(width: 10),
                        _RoundIcon(AppIcons.github, AppStrings.contactGithub,
                            () => Launcher.open(context, AppLinks.github)),
                      ]),
                      const SizedBox(height: 18),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: AppButton(
                          AppStrings.navResume,
                          icon: AppIcons.download,
                          expand: true,
                          onTap: () => _tap(context,
                              () => Launcher.open(context, AppLinks.resume)),
                        ),
                      ),
                    ]),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  const _DrawerTile(
      {required this.label,
      required this.icon,
      required this.onTap,
      this.trailing});
  final String label;
  final IconData icon;
  final IconData? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(right: 8, bottom: 2),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
            child: Row(children: [
              Icon(icon, size: 21, color: c.muted),
              const SizedBox(width: 14),
              Expanded(child: Text(label, style: AppText.title(context, 16.5))),
              Icon(trailing ?? AppIcons.next, size: 20, color: c.muted),
            ]),
          ),
        ),
      ),
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon(this.icon, this.tooltip, this.onTap);
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: c.card,
        shape: CircleBorder(side: BorderSide(color: c.line)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
              width: 44, height: 44, child: Icon(icon, size: 19, color: c.ink)),
        ),
      ),
    );
  }
}

class _HeaderLink extends StatefulWidget {
  const _HeaderLink(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  State<_HeaderLink> createState() => _HeaderLinkState();
}

class _HeaderLinkState extends State<_HeaderLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: _hover ? c.sunk : AppColors.white.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(widget.label,
              style: AppText.link(context, 14.5)
                  .copyWith(color: _hover ? c.ink : c.muted)),
        ),
      ),
    );
  }
}

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: context.isDark ? AppStrings.lightMode : AppStrings.darkMode,
        onPressed: toggleTheme,
        icon: Icon(context.isDark ? AppIcons.lightMode : AppIcons.darkMode,
            size: 20, color: context.c.ink),
      );
}
