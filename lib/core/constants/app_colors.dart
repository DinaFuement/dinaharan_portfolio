import 'package:flutter/material.dart';

/// All colours used in the app. Warm paper background + one accent,
/// kept deliberately quiet so the work (screenshots) stands out.
abstract final class AppColors {
  // Accent
  static const accent = Color(0xFF0E7490);
  static const accentDark = Color(0xFF5EC4D6);

  // Light
  static const paper = Color(0xFFFAF8F4);
  static const card = Color(0xFFFFFFFF);
  static const sunk = Color(0xFFF1EEE8);
  static const line = Color(0xFFE5E0D8);
  static const ink = Color(0xFF1A1A1A);
  static const muted = Color(0xFF5E5E5E);

  // Dark
  static const paperDark = Color(0xFF121212);
  static const cardDark = Color(0xFF1B1B1B);
  static const sunkDark = Color(0xFF232323);
  static const lineDark = Color(0xFF2E2E2E);
  static const inkDark = Color(0xFFEDEDED);
  static const mutedDark = Color(0xFFA3A3A3);

  // Misc
  static const live = Color(0xFF16A34A);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
}

/// Theme-aware colour set, read with `context.c`.
@immutable
class Palette extends ThemeExtension<Palette> {
  const Palette({
    required this.paper,
    required this.card,
    required this.sunk,
    required this.line,
    required this.ink,
    required this.muted,
    required this.accent,
  });

  final Color paper, card, sunk, line, ink, muted, accent;

  static const light = Palette(
    paper: AppColors.paper,
    card: AppColors.card,
    sunk: AppColors.sunk,
    line: AppColors.line,
    ink: AppColors.ink,
    muted: AppColors.muted,
    accent: AppColors.accent,
  );

  static const dark = Palette(
    paper: AppColors.paperDark,
    card: AppColors.cardDark,
    sunk: AppColors.sunkDark,
    line: AppColors.lineDark,
    ink: AppColors.inkDark,
    muted: AppColors.mutedDark,
    accent: AppColors.accentDark,
  );

  @override
  Palette copyWith({
    Color? paper,
    Color? card,
    Color? sunk,
    Color? line,
    Color? ink,
    Color? muted,
    Color? accent,
  }) =>
      Palette(
        paper: paper ?? this.paper,
        card: card ?? this.card,
        sunk: sunk ?? this.sunk,
        line: line ?? this.line,
        ink: ink ?? this.ink,
        muted: muted ?? this.muted,
        accent: accent ?? this.accent,
      );

  @override
  Palette lerp(Palette? o, double t) {
    if (o == null) return this;
    return Palette(
      paper: Color.lerp(paper, o.paper, t)!,
      card: Color.lerp(card, o.card, t)!,
      sunk: Color.lerp(sunk, o.sunk, t)!,
      line: Color.lerp(line, o.line, t)!,
      ink: Color.lerp(ink, o.ink, t)!,
      muted: Color.lerp(muted, o.muted, t)!,
      accent: Color.lerp(accent, o.accent, t)!,
    );
  }
}

extension PaletteX on BuildContext {
  Palette get c => Theme.of(this).extension<Palette>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
