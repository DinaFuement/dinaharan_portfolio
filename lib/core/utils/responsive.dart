import 'package:flutter/widgets.dart';

/// Breakpoints: mobile < 700, tablet 700–1023, desktop ≥ 1024.
abstract final class Responsive {
  static const double tablet = 700;
  static const double desktop = 1024;
  static const double maxWidth = 1120;

  static double width(BuildContext c) => MediaQuery.sizeOf(c).width;
  static bool isMobile(BuildContext c) => width(c) < tablet;
  static bool isTablet(BuildContext c) => width(c) >= tablet && width(c) < desktop;
  static bool isDesktop(BuildContext c) => width(c) >= desktop;

  static T pick<T>(BuildContext c, {required T mobile, T? tablet, required T desktop}) {
    if (isDesktop(c)) return desktop;
    if (isTablet(c)) return tablet ?? desktop;
    return mobile;
  }

  static double gutter(BuildContext c) => pick(c, mobile: 20, tablet: 32, desktop: 40);
}

/// Centres content and caps its width.
class PageBox extends StatelessWidget {
  const PageBox({super.key, required this.child, this.top = 0, this.bottom = 0});
  final Widget child;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxWidth),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              top,
              Responsive.gutter(context),
              bottom,
            ),
            child: child,
          ),
        ),
      );
}

/// Equal-width wrapping grid.
class Grid extends StatelessWidget {
  const Grid({super.key, required this.columns, required this.children, this.gap = 20});
  final int columns;
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, box) {
        final w = (box.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [for (final ch in children) SizedBox(width: w, child: ch)],
        );
      });
}
