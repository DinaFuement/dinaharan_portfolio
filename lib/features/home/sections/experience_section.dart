import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/basics.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PageBox(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(AppStrings.experienceTitle),
        const _Row(
          period: AppStrings.job1Period,
          title: AppStrings.job1Role,
          subtitle: AppStrings.job1Company,
          points: AppStrings.job1Points,
        ),
        const _Row(
          period: AppStrings.job2Period,
          title: AppStrings.job2Role,
          subtitle: AppStrings.job2Company,
          points: AppStrings.job2Points,
        ),
        const SizedBox(height: 56),
        Text(AppStrings.educationTitle, style: AppText.heading(context, 24)),
        const SizedBox(height: 16),
        const _Row(period: AppStrings.edu1Period, title: AppStrings.edu1Title, subtitle: AppStrings.edu1Meta),
        const _Row(period: '', title: AppStrings.edu2Title, subtitle: AppStrings.edu2Meta),
        const _Row(period: '', title: AppStrings.edu3Title, subtitle: AppStrings.edu3Meta, last: true),
      ]),
    );
  }
}

/// One timeline row: period on the left (desktop) or above (mobile).
class _Row extends StatelessWidget {
  const _Row({
    required this.period,
    required this.title,
    required this.subtitle,
    this.points = const [],
    this.last = false,
  });

  final String period;
  final String title;
  final String subtitle;
  final List<String> points;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final mobile = Responsive.isMobile(context);

    final body = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: AppText.title(context, 18)),
      const SizedBox(height: 2),
      Text(subtitle, style: AppText.small(context, 14.5)),
      if (points.isNotEmpty) ...[
        const SizedBox(height: 12),
        for (final pt in points)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.only(top: 10, right: 12),
                child: Container(width: 5, height: 1.5, color: c.muted),
              ),
              Expanded(child: Text(pt, style: AppText.body(context, 15))),
            ]),
          ),
      ],
    ]);

    final periodText = Text(period, style: AppText.small(context, 14).copyWith(color: c.ink));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line))),
      child: mobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (period.isNotEmpty) ...[periodText, const SizedBox(height: 6)],
              body,
            ])
          : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 200, child: Padding(padding: const EdgeInsets.only(top: 3), child: periodText)),
              Expanded(child: body),
            ]),
    );
  }
}
