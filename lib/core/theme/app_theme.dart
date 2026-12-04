import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Type scale. Fraunces (serif) for big headings gives it a personal,
/// editorial feel; Inter for everything you actually read.
abstract final class AppText {
  static TextStyle display(BuildContext c, double size) => GoogleFonts.fraunces(
        fontSize: size,
        height: 1.1,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.02 * size,
        color: c.c.ink,
      );

  static TextStyle heading(BuildContext c, double size) => GoogleFonts.fraunces(
        fontSize: size,
        height: 1.2,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.01 * size,
        color: c.c.ink,
      );

  static TextStyle title(BuildContext c, [double size = 17]) => GoogleFonts.inter(
        fontSize: size,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: c.c.ink,
      );

  static TextStyle body(BuildContext c, [double size = 16]) => GoogleFonts.inter(
        fontSize: size,
        height: 1.65,
        color: c.c.muted,
      );

  static TextStyle small(BuildContext c, [double size = 13.5]) => GoogleFonts.inter(
        fontSize: size,
        height: 1.45,
        color: c.c.muted,
      );

  static TextStyle link(BuildContext c, [double size = 15]) => GoogleFonts.inter(
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: c.c.ink,
      );
}

abstract final class AppTheme {
  static ThemeData light() => _build(Brightness.light, Palette.light);
  static ThemeData dark() => _build(Brightness.dark, Palette.dark);

  static ThemeData _build(Brightness b, Palette p) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: ColorScheme.fromSeed(
        seedColor: p.accent,
        brightness: b,
        primary: p.accent,
        surface: p.card,
      ),
      scaffoldBackgroundColor: p.paper,
      dividerColor: p.line,
      extensions: [p],
    );

    OutlineInputBorder border(Color color, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: color, width: w),
        );

    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme)
          .apply(bodyColor: p.muted, displayColor: p.ink),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.accent,
        selectionColor: p.accent.withValues(alpha: .2),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.card,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: GoogleFonts.inter(color: p.muted.withValues(alpha: .6), fontSize: 15),
        border: border(p.line),
        enabledBorder: border(p.line),
        focusedBorder: border(p.ink, 1.4),
        errorBorder: border(Colors.red.shade300),
        focusedErrorBorder: border(Colors.red.shade400, 1.4),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: p.ink,
        contentTextStyle: GoogleFonts.inter(color: p.paper, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      tooltipTheme: TooltipThemeData(
        textStyle: GoogleFonts.inter(color: p.paper, fontSize: 12),
        decoration: BoxDecoration(color: p.ink, borderRadius: BorderRadius.circular(4)),
      ),
    );
  }
}
