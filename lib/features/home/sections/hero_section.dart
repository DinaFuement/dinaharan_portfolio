import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_links.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/launcher.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/basics.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onWork, required this.onContact});
  final VoidCallback onWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final desktop = Responsive.isDesktop(context);
    final mobile = Responsive.isMobile(context);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.heroHello, style: AppText.title(context, mobile ? 17 : 19).copyWith(color: c.muted)),
        const SizedBox(height: 12),
        Text(AppStrings.heroLine,
            style: AppText.display(context, Responsive.pick(context, mobile: 38, tablet: 50, desktop: 60))),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(AppStrings.heroIntro, style: AppText.body(context, mobile ? 16 : 17.5)),
        ),
        const SizedBox(height: 24),
        // "Currently" note — the small personal detail that keeps it real.
        Container(
          constraints: const BoxConstraints(maxWidth: 620),
          padding: const EdgeInsets.only(left: 14),
          decoration: BoxDecoration(border: Border(left: BorderSide(color: c.accent, width: 2))),
          child: Text.rich(TextSpan(children: [
            TextSpan(
                text: '${AppStrings.heroNowLabel}: ',
                style: AppText.small(context, 14.5).copyWith(color: c.ink, fontWeight: FontWeight.w600)),
            TextSpan(text: AppStrings.heroNow, style: AppText.small(context, 14.5)),
          ])),
        ),
        const SizedBox(height: 32),
        Wrap(spacing: 12, runSpacing: 12, children: [
          AppButton(AppStrings.heroCtaWork, onTap: onWork),
          AppButton(AppStrings.heroCtaContact, onTap: onContact, outlined: true),
        ]),
        const SizedBox(height: 24),
        Wrap(spacing: 20, runSpacing: 10, children: [
          TextLink(AppStrings.contactGithub, onTap: () => Launcher.open(context, AppLinks.github)),
          TextLink(AppStrings.contactLinkedin, onTap: () => Launcher.open(context, AppLinks.linkedin)),
          TextLink(AppStrings.navResume, onTap: () => Launcher.open(context, AppLinks.resume)),
        ]),
      ],
    );

    return PageBox(
      top: Responsive.pick(context, mobile: 40, desktop: 96),
      child: desktop
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 7, child: text),
              const SizedBox(width: 64),
              const Expanded(flex: 3, child: Padding(padding: EdgeInsets.only(top: 40), child: _Photo())),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(width: 96, height: 96, child: _Photo()),
              const SizedBox(height: 24),
              text,
            ]),
    );
  }
}

/// Your photo if [AppImages.profile] is set, otherwise initials.
class _Photo extends StatelessWidget {
  const _Photo();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final small = !Responsive.isDesktop(context);
    return AspectRatio(
      aspectRatio: small ? 1 : 4 / 5,
      child: Container(
        decoration: BoxDecoration(
          color: c.sunk,
          borderRadius: BorderRadius.circular(small ? 20 : 16),
          border: Border.all(color: c.line),
        ),
        clipBehavior: Clip.antiAlias,
        alignment: Alignment.center,
        child: AppImages.profile != null
            ? Image.asset(AppImages.profile!, fit: BoxFit.cover, width: double.infinity, height: double.infinity)
            : Column(mainAxisSize: MainAxisSize.min, children: [
                Text(AppStrings.initials,
                    style: AppText.display(context, small ? 34 : 72).copyWith(color: c.muted)),
                if (!small) ...[
                  const SizedBox(height: 10),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: AppColors.live, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Text(AppStrings.location, style: AppText.small(context, 13)),
                  ]),
                ],
              ]),
      ),
    );
  }
}
