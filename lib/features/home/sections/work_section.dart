import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/data/projects.dart';
import '../../../core/models/project.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/basics.dart';

class WorkSection extends StatelessWidget {
  const WorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = projects.where((p) => p.featured).toList();
    final rest = projects.where((p) => !p.featured).toList();

    return PageBox(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(AppStrings.workTitle, subtitle: AppStrings.workSubtitle),
        for (final p in featured) ...[
          _FeaturedCard(p),
          const SizedBox(height: 20),
        ],
        Grid(
          columns: Responsive.pick(context, mobile: 1, tablet: 2, desktop: 3),
          children: [for (final p in rest) _ProjectCard(p)],
        ),
      ]),
    );
  }
}

/// push (not go) so the project page sits on top of Home:
/// the app bar back arrow and Android's system back both return here.
void _open(BuildContext context, Project p) => context.push(Routes.project(p.slug));

/// Big card for the main project: text + a strip of screenshots.
class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard(this.project);
  final Project project;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final desktop = Responsive.isDesktop(context);
    final p = project;

    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(spacing: 14, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
        Text(AppStrings.featured, style: AppText.small(context, 13).copyWith(color: c.accent, fontWeight: FontWeight.w600)),
        if (p.live) const LiveDot(AppStrings.live),
      ]),
      const SizedBox(height: 10),
      Text(p.title, style: AppText.heading(context, desktop ? 32 : 26)),
      const SizedBox(height: 4),
      Text('${p.type} · ${p.platform ?? ''}', style: AppText.small(context)),
      const SizedBox(height: 14),
      Text(p.summary, style: AppText.body(context)),
      const SizedBox(height: 16),
      TagWrap(p.tech.take(6).toList()),
      const SizedBox(height: 20),
      _ViewLink(onTap: () => _open(context, p)),
    ]);

    // Up to 3 screenshots side by side, all fitted (never cropped).
    final shots = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: c.sunk, borderRadius: BorderRadius.circular(10)),
      child: Row(children: [
        for (var i = 0; i < p.images.length && i < 3; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Expanded(
            child: AspectRatio(
              aspectRatio: p.imageAspect,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(p.images[i], fit: BoxFit.contain),
              ),
            ),
          ),
        ],
      ]),
    );

    return OutlineCard(
      onTap: () => _open(context, p),
      padding: EdgeInsets.all(desktop ? 28 : 18),
      child: desktop
          ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(flex: 5, child: info),
              const SizedBox(width: 40),
              Expanded(flex: 6, child: shots),
            ])
          : Column(children: [shots, const SizedBox(height: 20), info]),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard(this.project);
  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    final mobile = Responsive.isMobile(context);
    return OutlineCard(
      onTap: () => _open(context, p),
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Cover(p),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.title, style: AppText.title(context, 17)),
            const SizedBox(height: 2),
            Text(p.type, style: AppText.small(context, 13)),
            const SizedBox(height: 10),
            SizedBox(
              height: mobile ? null : 48,
              child: Text(p.summary,
                  maxLines: 2, overflow: TextOverflow.ellipsis, style: AppText.body(context, 14.5)),
            ),
            const SizedBox(height: 12),
            Row(children: [
              const _ViewLink(),
              const Spacer(),
              Text('${p.images.length} ${AppStrings.screenshotsCount}', style: AppText.small(context, 12.5)),
            ]),
            const SizedBox(height: 4),
          ]),
        ),
      ]),
    );
  }
}

/// Card cover: portrait projects show 2 screenshots side by side,
/// web projects show 1. Always BoxFit.contain inside a 4:3 box.
class _Cover extends StatelessWidget {
  const _Cover(this.project);
  final Project project;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = project;
    final count = p.isLandscape ? 1 : 2;
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: c.sunk, borderRadius: BorderRadius.circular(8)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < count && i < p.images.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Flexible(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(p.images[i], fit: BoxFit.contain),
              ),
            ),
          ],
        ]),
      ),
    );
  }
}

class _ViewLink extends StatelessWidget {
  const _ViewLink({this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final row = Row(mainAxisSize: MainAxisSize.min, children: [
      Text(AppStrings.viewProject, style: AppText.link(context, 14.5)),
      const SizedBox(width: 4),
      Icon(AppIcons.forward, size: 16, color: c.ink),
    ]);
    if (onTap == null) return row;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: row),
    );
  }
}
