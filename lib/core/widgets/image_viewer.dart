import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_strings.dart';
import '../theme/app_theme.dart';

/// Full-screen swipeable viewer with pinch-zoom, arrow keys and counter.
Future<void> showImageViewer(
  BuildContext context, {
  required List<String> images,
  required List<String> captions,
  int initial = 0,
}) {
  return showGeneralDialog(
    context: context,
    barrierColor: AppColors.black.withValues(alpha: .92),
    barrierDismissible: true,
    barrierLabel: AppStrings.close,
    transitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (_, __, ___) =>
        _Viewer(images: images, captions: captions, initial: initial),
    transitionBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
  );
}

class _Viewer extends StatefulWidget {
  const _Viewer({required this.images, required this.captions, required this.initial});
  final List<String> images;
  final List<String> captions;
  final int initial;

  @override
  State<_Viewer> createState() => _ViewerState();
}

class _ViewerState extends State<_Viewer> {
  late final PageController _pc = PageController(initialPage: widget.initial);
  late int _i = widget.initial;

  void _go(int d) {
    final n = (_i + d).clamp(0, widget.images.length - 1);
    _pc.animateToPage(n, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const white = AppColors.white;
    final caption = _i < widget.captions.length ? widget.captions[_i] : '';
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _go(1),
        const SingleActivator(LogicalKeyboardKey.escape): () => Navigator.pop(context),
      },
      child: Focus(
        autofocus: true,
        child: Material(
          type: MaterialType.transparency,
          child: SafeArea(
            child: Stack(children: [
              PageView.builder(
                controller: _pc,
                itemCount: widget.images.length,
                onPageChanged: (i) => setState(() => _i = i),
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.fromLTRB(16, 64, 16, 64),
                  child: InteractiveViewer(
                    maxScale: 4,
                    child: Image.asset(widget.images[i], fit: BoxFit.contain),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: IconButton(
                  tooltip: AppStrings.close,
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(AppIcons.close, color: white),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 18,
                child: Text(
                  '$caption   ${_i + 1} / ${widget.images.length}',
                  textAlign: TextAlign.center,
                  style: AppText.small(context, 14).copyWith(color: white.withValues(alpha: .85)),
                ),
              ),
              if (_i > 0)
                Align(
                  alignment: Alignment.centerLeft,
                  child: _Arrow(icon: AppIcons.prev, onTap: () => _go(-1)),
                ),
              if (_i < widget.images.length - 1)
                Align(
                  alignment: Alignment.centerRight,
                  child: _Arrow(icon: AppIcons.next, onTap: () => _go(1)),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(8),
        child: IconButton.filled(
          style: IconButton.styleFrom(backgroundColor: AppColors.white.withValues(alpha: .12)),
          onPressed: onTap,
          icon: Icon(icon, color: AppColors.white, size: 28),
        ),
      );
}
