import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../theme/app_theme.dart';

/// A fixed-ratio box that always shows the WHOLE image (BoxFit.contain),
/// so portrait "reel" screenshots, phone shots or web shots all fit cleanly.
class ScreenshotFrame extends StatefulWidget {
  const ScreenshotFrame({
    super.key,
    required this.path,
    required this.aspect,
    this.onTap,
    this.caption,
    this.padding = 10,
  });

  final String path;
  final double aspect;
  final VoidCallback? onTap;
  final String? caption;
  final double padding;

  @override
  State<ScreenshotFrame> createState() => _ScreenshotFrameState();
}

class _ScreenshotFrameState extends State<ScreenshotFrame> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final frame = AspectRatio(
      aspectRatio: widget.aspect,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        decoration: BoxDecoration(
          color: c.sunk,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _hover ? c.muted : c.line),
        ),
        padding: EdgeInsets.all(widget.padding),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                widget.path,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.medium,
                errorBuilder: (_, __, ___) => Center(
                  child: Icon(AppIcons.image, size: 32, color: c.muted),
                ),
              ),
            ),
            if (widget.onTap != null)
              Positioned(
                right: 6,
                bottom: 6,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 160),
                  opacity: _hover ? 1 : 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: c.ink.withValues(alpha: .75),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(AppIcons.zoom, size: 14, color: c.paper),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return MouseRegion(
      cursor:
          widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: widget.caption == null
            ? frame
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  frame,
                  const SizedBox(height: 8),
                  Text(
                    widget.caption!,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.small(context, 13),
                  ),
                ],
              ),
      ),
    );
  }
}
