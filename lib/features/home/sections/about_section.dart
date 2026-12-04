import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/basics.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = Responsive.isDesktop(context);
    final copy = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final para in const [AppStrings.aboutP1, AppStrings.aboutP2, AppStrings.aboutP3]) ...[
        Text(para, style: AppText.body(context, 16.5)),
        const SizedBox(height: 16),
      ],
    ]);

    const groups = [
      (AppStrings.stackMobileTitle, AppStrings.stackMobile),
      (AppStrings.stackFirebaseTitle, AppStrings.stackFirebase),
      (AppStrings.stackWebTitle, AppStrings.stackWeb),
      (AppStrings.stackToolsTitle, AppStrings.stackTools),
    ];

    final stack = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(AppStrings.aboutStackTitle, style: AppText.title(context, 17)),
      const SizedBox(height: 16),
      Grid(
        columns: Responsive.isMobile(context) ? 1 : 2,
        gap: 24,
        children: [for (final (t, items) in groups) _StackList(title: t, items: items)],
      ),
    ]);

    return PageBox(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(AppStrings.aboutTitle),
        if (desktop)
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 6, child: copy),
            const SizedBox(width: 64),
            Expanded(flex: 5, child: stack),
          ])
        else ...[
          copy,
          const SizedBox(height: 16),
          stack,
        ],
      ]),
    );
  }
}

class _StackList extends StatelessWidget {
  const _StackList({required this.title, required this.items});
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: AppText.small(context, 13).copyWith(color: c.accent, fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      for (final it in items)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
          child: Text(it, style: AppText.body(context, 15).copyWith(color: c.ink)),
        ),
    ]);
  }
}
