import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/data/projects.dart';
import '../../core/models/project.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/launcher.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/basics.dart';
import '../../core/widgets/screenshot_gallery.dart';
import '../../core/widgets/site_footer.dart';
import '../../core/widgets/site_header.dart';

/// Back to Home: pop if we came from Home (normal case),
/// otherwise (deep link / page refresh on web) go to Home.
void goBack(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(Routes.home);
  }
}

/// One page per project: /projects/slug
/// Sections without content (e.g. no features yet) are simply hidden.
class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context) {
    final project = projectBySlug(slug);
    final gap = Responsive.pick<double>(context, mobile: 48, desktop: 72);

    return Scaffold(
      appBar: SiteHeader(
        onBack: () => goBack(context),
        onLogo: () => goBack(context),
        items: [
          NavItem(
              AppStrings.allProjects, AppIcons.navWork, () => goBack(context))
        ],
      ),
      body: project == null
          ? const _NotFound()
          : SingleChildScrollView(
              // Key resets scroll position when moving to the next project.
              key: ValueKey(project.slug),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Header(project),
                    SizedBox(height: gap * .7),
                    _Gallery(project),
                    SizedBox(height: gap),
                    _Details(project),
                    SizedBox(height: gap),
                    _Next(nextProject(project)),
                    SizedBox(height: gap),
                    const SiteFooter(),
                  ]),
            ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.p);
  final Project p;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final meta = <(String, String)>[
      if (p.role != null) (AppStrings.metaRole, p.role!),
      if (p.when != null) (AppStrings.metaWhen, p.when!),
      if (p.platform != null) (AppStrings.metaPlatform, p.platform!),
      (AppStrings.metaType, p.type),
    ];

    final links = [
      if (p.playStore != null)
        AppButton(AppStrings.openPlayStore,
            icon: AppIcons.playStore,
            onTap: () => Launcher.open(context, p.playStore!)),
      if (p.appStore != null)
        AppButton(AppStrings.openAppStore,
            icon: AppIcons.appStore,
            outlined: true,
            onTap: () => Launcher.open(context, p.appStore!)),
      if (p.repo != null)
        AppButton(AppStrings.openRepo,
            icon: AppIcons.github,
            outlined: true,
            onTap: () => Launcher.open(context, p.repo!)),
    ];

    return PageBox(
      top: Responsive.pick(context, mobile: 28, desktop: 56),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TextLink(AppStrings.allProjects,
            icon: null, size: 14, onTap: () => goBack(context)),
        const SizedBox(height: 24),
        if (p.live) ...[
          const LiveDot(AppStrings.live),
          const SizedBox(height: 10)
        ],
        Text(p.title,
            style: AppText.display(context,
                Responsive.pick(context, mobile: 36, tablet: 46, desktop: 54))),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(p.summary,
              style: AppText.body(
                  context, Responsive.isMobile(context) ? 16.5 : 18)),
        ),
        const SizedBox(height: 28),
        // Meta strip
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border.symmetric(horizontal: BorderSide(color: c.line)),
          ),
          child: Wrap(spacing: 40, runSpacing: 14, children: [
            for (final (k, v) in meta)
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(k, style: AppText.small(context, 12.5)),
                    const SizedBox(height: 2),
                    Text(v, style: AppText.title(context, 15)),
                  ]),
          ]),
        ),
        if (links.isNotEmpty) ...[
          const SizedBox(height: 24),
          Wrap(spacing: 12, runSpacing: 12, children: links),
        ],
      ]),
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery(this.p);
  final Project p;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      PageBox(
        child: Wrap(
          spacing: 12,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            Text(AppStrings.screenshots, style: AppText.heading(context, 22)),
            Text(p.demoImages ? AppStrings.demoNotice : AppStrings.tapToEnlarge,
                style: AppText.small(context, 13)),
          ],
        ),
      ),
      const SizedBox(height: 16),
      // Full-bleed so the row can scroll past the page edges.
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxWidth),
          child: ScreenshotGallery(project: p),
        ),
      ),
    ]);
  }
}

class _Details extends StatelessWidget {
  const _Details(this.p);
  final Project p;

  @override
  Widget build(BuildContext context) {
    final desktop = Responsive.isDesktop(context);

    final main =
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _Block(
        title: AppStrings.overview,
        child: Text(p.overview, style: AppText.body(context, 16.5)),
      ),
      if (p.contributions.isNotEmpty)
        _Block(
          title: AppStrings.whatIDid,
          child:
              Column(children: [for (final d in p.contributions) _Bullet(d)]),
        ),
      if (p.features.isNotEmpty)
        _Block(
          title: AppStrings.keyFeatures,
          child: Column(children: [for (final f in p.features) _FeatureRow(f)]),
        ),
    ]);

    final side = _Block(title: AppStrings.builtWith, child: TagWrap(p.tech));

    return PageBox(
      child: desktop
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 7, child: main),
              const SizedBox(width: 64),
              Expanded(flex: 3, child: side),
            ])
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [main, side]),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 40),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppText.heading(context, 22)),
          const SizedBox(height: 14),
          child,
        ]),
      );
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 11, right: 12),
            child: Container(width: 6, height: 1.5, color: context.c.muted),
          ),
          Expanded(child: Text(text, style: AppText.body(context, 16))),
        ]),
      );
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow(this.f);
  final ProjectFeature f;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
            border: Border(top: BorderSide(color: context.c.line))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(f.title, style: AppText.title(context, 16.5)),
          const SizedBox(height: 6),
          Text(f.body, style: AppText.body(context, 15.5)),
        ]),
      );
}

class _Next extends StatelessWidget {
  const _Next(this.next);
  final Project next;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return PageBox(
      child: OutlineCard(
        // Replace (not push) so back always returns to Home, not the previous project.
        onTap: () => context.pushReplacement(Routes.project(next.slug)),
        padding: const EdgeInsets.all(22),
        child: Row(children: [
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(AppStrings.nextProject, style: AppText.small(context, 13)),
              const SizedBox(height: 4),
              Text(next.title, style: AppText.heading(context, 24)),
              const SizedBox(height: 2),
              Text(next.type, style: AppText.small(context, 14)),
            ]),
          ),
          Icon(AppIcons.forward, color: c.ink),
        ]),
      ),
    );
  }
}

class _NotFound extends StatelessWidget {
  const _NotFound();

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(AppStrings.notFoundTitle, style: AppText.heading(context, 30)),
            const SizedBox(height: 10),
            Text(AppStrings.notFoundBody,
                style: AppText.body(context), textAlign: TextAlign.center),
            const SizedBox(height: 20),
            AppButton(AppStrings.goHome, onTap: () => context.go(Routes.home)),
          ]),
        ),
      );
}
