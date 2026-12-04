import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';

/// Plain section heading: serif title, optional one-line subtitle.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: AppText.heading(context, Responsive.pick(context, mobile: 28, desktop: 36))),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(subtitle!, style: AppText.body(context)),
            ),
          ],
        ],
      ),
    );
  }
}

/// Small outlined tag for tech names.
class Tag extends StatelessWidget {
  const Tag(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: context.c.line),
        ),
        child: Text(text, style: AppText.small(context, 12.5).copyWith(color: context.c.ink)),
      );
}

class TagWrap extends StatelessWidget {
  const TagWrap(this.items, {super.key});
  final List<String> items;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: 6, runSpacing: 6, children: [for (final t in items) Tag(t)]);
}

/// Inline text link that underlines on hover.
class TextLink extends StatefulWidget {
  const TextLink(this.label, {super.key, required this.onTap, this.icon = AppIcons.outward, this.size = 15});
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final double size;

  @override
  State<TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<TextLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final color = _hover ? context.c.accent : context.c.ink;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(widget.label,
              style: AppText.link(context, widget.size).copyWith(
                color: color,
                decoration: TextDecoration.underline,
                decorationColor: _hover ? color : context.c.line,
                decorationThickness: 1.5,
              )),
          if (widget.icon != null) ...[
            const SizedBox(width: 3),
            Icon(widget.icon, size: widget.size, color: color),
          ],
        ]),
      ),
    );
  }
}

/// Two button styles: solid ink, or outlined.
class AppButton extends StatelessWidget {
  const AppButton(this.label, {super.key, required this.onTap, this.icon, this.outlined = false, this.expand = false});
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool outlined;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(expand ? double.infinity : 0, 48)),
      padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 20)),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      textStyle: WidgetStatePropertyAll(GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
      elevation: const WidgetStatePropertyAll(0),
      backgroundColor: WidgetStateProperty.resolveWith((s) {
        if (outlined) return s.contains(WidgetState.hovered) ? c.sunk : Colors.transparent;
        return s.contains(WidgetState.hovered) ? c.ink.withValues(alpha: .85) : c.ink;
      }),
      foregroundColor: WidgetStatePropertyAll(outlined ? c.ink : c.paper),
      side: WidgetStatePropertyAll(BorderSide(color: outlined ? c.line : c.ink)),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    );
    final child = Row(mainAxisSize: MainAxisSize.min, children: [
      Text(label),
      if (icon != null) ...[const SizedBox(width: 8), Icon(icon, size: 18)],
    ]);
    return TextButton(style: style, onPressed: onTap, child: child);
  }
}

/// Bordered card that darkens its border on hover. Optional tap.
class OutlineCard extends StatefulWidget {
  const OutlineCard({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(20)});
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  State<OutlineCard> createState() => _OutlineCardState();
}

class _OutlineCardState extends State<OutlineCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final interactive = widget.onTap != null;
    return MouseRegion(
      cursor: interactive ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: c.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: interactive && _hover ? c.muted : c.line),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Tiny green-dot label, e.g. "Live".
class LiveDot extends StatelessWidget {
  const LiveDot(this.label, {super.key});
  final String label;

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 7,
          height: 7,
          decoration: const BoxDecoration(color: AppColors.live, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppText.small(context, 13).copyWith(color: context.c.ink)),
      ]);
}
