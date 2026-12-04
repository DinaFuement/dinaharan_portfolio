import 'package:flutter/material.dart';

import '../../core/constants/app_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/site_footer.dart';
import '../../core/widgets/site_header.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/work_section.dart';

enum HomeSection { top, work, about, experience, contact }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _keys = {for (final s in HomeSection.values) s: GlobalKey()};

  void _goTo(HomeSection s) {
    final ctx = _keys[s]!.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(ctx,
        duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
  }

  Widget _at(HomeSection s, Widget child) => KeyedSubtree(key: _keys[s], child: child);

  @override
  Widget build(BuildContext context) {
    final gap = Responsive.pick<double>(context, mobile: 72, desktop: 120);
    final navItems = [
      NavItem(AppStrings.navWork, AppIcons.navWork, () => _goTo(HomeSection.work)),
      NavItem(AppStrings.navAbout, AppIcons.navAbout, () => _goTo(HomeSection.about)),
      NavItem(AppStrings.navExperience, AppIcons.navExperience, () => _goTo(HomeSection.experience)),
      NavItem(AppStrings.navContact, AppIcons.navContact, () => _goTo(HomeSection.contact)),
    ];
    return Scaffold(
      appBar: SiteHeader(
        onLogo: () => _goTo(HomeSection.top),
        items: navItems,
      ),
      endDrawer: SiteDrawer(items: navItems),
      body: SingleChildScrollView(
        child: Column(children: [
          _at(HomeSection.top,
              HeroSection(
                onWork: () => _goTo(HomeSection.work),
                onContact: () => _goTo(HomeSection.contact),
              )),
          SizedBox(height: gap * .7),
          _at(HomeSection.work, const WorkSection()),
          SizedBox(height: gap),
          _at(HomeSection.about, const AboutSection()),
          SizedBox(height: gap),
          _at(HomeSection.experience, const ExperienceSection()),
          SizedBox(height: gap),
          _at(HomeSection.contact, const ContactSection()),
          SizedBox(height: gap),
          SiteFooter(onTop: () => _goTo(HomeSection.top)),
        ]),
      ),
    );
  }
}
