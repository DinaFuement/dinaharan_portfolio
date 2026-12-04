import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_strings.dart';
import '../models/project.dart';
import '../utils/responsive.dart';
import 'image_viewer.dart';
import 'screenshot_frame.dart';

/// Horizontally scrollable row of 3–4 screenshots.
/// - Each item keeps the project's aspect ratio (9:16 phone / 16:10 web).
/// - Swipe on touch, arrow buttons on desktop.
/// - Tap opens the full-screen viewer.
class ScreenshotGallery extends StatefulWidget {
  const ScreenshotGallery({super.key, required this.project});
  final Project project;

  @override
  State<ScreenshotGallery> createState() => _ScreenshotGalleryState();
}

class _ScreenshotGalleryState extends State<ScreenshotGallery> {
  final _sc = ScrollController();
  bool _canLeft = false;
  bool _canRight = true;

  @override
  void initState() {
    super.initState();
    _sc.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void dispose() {
    _sc.dispose();
    super.dispose();
  }

  void _update() {
    if (!_sc.hasClients) return;
    final p = _sc.position;
    final l = p.pixels > 4;
    final r = p.pixels < p.maxScrollExtent - 4;
    if (l != _canLeft || r != _canRight) {
      setState(() {
        _canLeft = l;
        _canRight = r;
      });
    }
  }

  void _scrollBy(double dx) => _sc.animateTo(
        (_sc.offset + dx).clamp(0, _sc.position.maxScrollExtent),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final landscape = p.isLandscape;
    // Height of the screenshot box; width follows the aspect ratio.
    final h = landscape
        ? Responsive.pick<double>(context, mobile: 210, tablet: 300, desktop: 340)
        : Responsive.pick<double>(context, mobile: 400, tablet: 460, desktop: 520);
    final w = h * p.imageAspect;
    final gutter = Responsive.gutter(context);
    final showArrows = !Responsive.isMobile(context);

    return SizedBox(
      height: h + 30,
      child: Stack(children: [
        ListView.separated(
          controller: _sc,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: gutter),
          itemCount: p.images.length,
          separatorBuilder: (_, __) => const SizedBox(width: 16),
          itemBuilder: (_, i) => SizedBox(
            width: w,
            child: ScreenshotFrame(
              path: p.images[i],
              aspect: p.imageAspect,
              caption: i < p.imageCaptions.length ? p.imageCaptions[i] : null,
              onTap: () => showImageViewer(
                context,
                images: p.images,
                captions: p.imageCaptions,
                initial: i,
              ),
            ),
          ),
        ),
        if (showArrows && _canLeft)
          Positioned(
            left: gutter - 8,
            top: h / 2 - 22,
            child: _ArrowButton(
              icon: AppIcons.prev,
              tooltip: AppStrings.scrollLeft,
              onTap: () => _scrollBy(-(w + 16)),
            ),
          ),
        if (showArrows && _canRight)
          Positioned(
            right: gutter - 8,
            top: h / 2 - 22,
            child: _ArrowButton(
              icon: AppIcons.next,
              tooltip: AppStrings.scrollRight,
              onTap: () => _scrollBy(w + 16),
            ),
          ),
      ]),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.icon, required this.tooltip, required this.onTap});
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
        elevation: 2,
        shadowColor: AppColors.black.withValues(alpha: .2),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 44, height: 44, child: Icon(icon, color: c.ink)),
        ),
      ),
    );
  }
}
