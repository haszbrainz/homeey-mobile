import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum HomeeyThemeMode { light, dark, glass }

@immutable
class HomeeyColors extends ThemeExtension<HomeeyColors> {
  const HomeeyColors({
    required this.mode,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.primary,
    required this.primarySoft,
    required this.onPrimary,
    required this.secondary,
    required this.ink,
    required this.muted,
    required this.buttonStroke,
    required this.error,
    required this.errorSoft,
    required this.okBg,
    required this.okInk,
    required this.warnBg,
    required this.warnInk,
    required this.infoBg,
    required this.infoInk,
    required this.dangerBg,
    required this.dangerInk,
  });

  final HomeeyThemeMode mode;
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color primary;
  final Color primarySoft;
  final Color onPrimary;
  final Color secondary;
  final Color ink;
  final Color muted;
  final Color buttonStroke;
  final Color error;
  final Color errorSoft;
  final Color okBg;
  final Color okInk;
  final Color warnBg;
  final Color warnInk;
  final Color infoBg;
  final Color infoInk;
  final Color dangerBg;
  final Color dangerInk;

  // Exact tokens from DESIGN.md
  static const HomeeyColors light = HomeeyColors(
    mode: HomeeyThemeMode.light,
    surface: Color(0xFFFFFFFF),
    surfaceContainer: Color(0xFFF7FAF9),
    surfaceContainerHigh: Color(0xFFEDF2F1),
    primary: Color(0xFF0F766E),
    primarySoft: Color(0xFFE6F4F1),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF475569),
    ink: Color(0xFF111827),
    muted: Color(0xFF475569),
    buttonStroke: Color(0xFFCBD5E1),
    error: Color(0xFFB91C1C),
    errorSoft: Color(0xFFFEF2F2),
    okBg: Color(0xFFE6F4F1),
    okInk: Color(0xFF0F766E),
    warnBg: Color(0xFFFEF3C7),
    warnInk: Color(0xFF92400E),
    infoBg: Color(0xFFF7FAF9),
    infoInk: Color(0xFF334155),
    dangerBg: Color(0xFFFEE2E2),
    dangerInk: Color(0xFFB91C1C),
  );

  // First-class dark scheme derived from the exact same teal & slate family
  static const HomeeyColors dark = HomeeyColors(
    mode: HomeeyThemeMode.dark,
    surface: Color(0xFF0E1413),
    surfaceContainer: Color(0xFF18211F),
    surfaceContainerHigh: Color(0xFF222E2B),
    primary: Color(0xFF2DD4BF),
    primarySoft: Color(0xFF13332F),
    onPrimary: Color(0xFF042F2E),
    secondary: Color(0xFF94A3B8),
    ink: Color(0xFFF8FAFC),
    muted: Color(0xFF94A3B8),
    buttonStroke: Color(0xFF334155),
    error: Color(0xFFEF4444),
    errorSoft: Color(0xFF3B1515),
    okBg: Color(0xFF13332F),
    okInk: Color(0xFF5EEAD4),
    warnBg: Color(0xFF3B2A12),
    warnInk: Color(0xFFFCD34D),
    infoBg: Color(0xFF1E293B),
    infoInk: Color(0xFFCBD5E1),
    dangerBg: Color(0xFF3B1515),
    dangerInk: Color(0xFFFCA5A5),
  );

  // Soft tinted variant (flat, zero blur/glass clutter)
  static const HomeeyColors soft = HomeeyColors(
    mode: HomeeyThemeMode.glass,
    surface: Color(0xFFF6FAF9),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHigh: Color(0xFFE7F0EE),
    primary: Color(0xFF0F766E),
    primarySoft: Color(0xFFE2F3EF),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF475569),
    ink: Color(0xFF111827),
    muted: Color(0xFF475569),
    buttonStroke: Color(0xFFCBD5E1),
    error: Color(0xFFB91C1C),
    errorSoft: Color(0xFFFEF2F2),
    okBg: Color(0xFFE2F3EF),
    okInk: Color(0xFF0F766E),
    warnBg: Color(0xFFFEF3C7),
    warnInk: Color(0xFF92400E),
    infoBg: Color(0xFFE7F0EE),
    infoInk: Color(0xFF334155),
    dangerBg: Color(0xFFFEE2E2),
    dangerInk: Color(0xFFB91C1C),
  );

  // Backward-compatible semantic aliases
  Color get line => surfaceContainerHigh;
  Color get tint => surfaceContainer;

  @override
  HomeeyColors copyWith({HomeeyThemeMode? mode}) => this;

  @override
  HomeeyColors lerp(ThemeExtension<HomeeyColors>? other, double t) {
    if (other is! HomeeyColors) return this;
    return t < 0.5 ? this : other;
  }
}

class HomeeyTheme {
  const HomeeyTheme._();

  static const Duration stateChangeDuration = Duration(milliseconds: 150);
  static const Duration surfaceEnterDuration = Duration(milliseconds: 280);
  static const Duration surfaceExitDuration = Duration(milliseconds: 160);
  static const Curve easeOutCurve = Cubic(0.22, 1, 0.36, 1);

  static ThemeData build(HomeeyThemeMode mode) {
    final c = switch (mode) {
      HomeeyThemeMode.dark => HomeeyColors.dark,
      HomeeyThemeMode.light || HomeeyThemeMode.glass => HomeeyColors.light,
    };
    final brightness = mode == HomeeyThemeMode.dark
        ? Brightness.dark
        : Brightness.light;

    final baseText = GoogleFonts.plusJakartaSansTextTheme(
      brightness == Brightness.dark
          ? ThemeData.dark().textTheme
          : ThemeData.light().textTheme,
    );

    final textTheme = baseText.copyWith(
      // headline-lg: capped at max 20px, calm weight & zero negative tracking
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: .w600,
        height: 1.25,
        letterSpacing: 0,
        color: c.ink,
      ),
      // headline-md: section title
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: .w600,
        height: 1.3,
        letterSpacing: 0,
        color: c.ink,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: .w600,
        height: 1.25,
        letterSpacing: 0,
        color: c.ink,
      ),
      // titleMedium -> label-lg / section lead
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: .w600,
        height: 1.25,
        color: c.ink,
      ),
      // body-lg: 17 / 400 / 1.5
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 17,
        fontWeight: .w400,
        height: 1.5,
        color: c.ink,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 15,
        fontWeight: .w400,
        height: 1.45,
        color: c.ink,
      ),
      bodySmall: GoogleFonts.plusJakartaSans(
        fontSize: 13.5,
        fontWeight: .w400,
        height: 1.4,
        color: c.muted,
      ),
      // label-lg: 16 / 600 / 1.25
      labelLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: .w600,
        height: 1.25,
        color: c.ink,
      ),
      // label-sm: 12 / 500 / 1.3
      labelSmall: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: .w500,
        height: 1.3,
        color: c.muted,
      ),
    );

    const noBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide.none,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: c.surface,
      canvasColor: c.surface,
      splashFactory: InkSparkle.splashFactory,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.primary,
        onPrimary: c.onPrimary,
        secondary: c.secondary,
        onSecondary: c.onPrimary,
        error: c.error,
        onError: Colors.white,
        surface: c.surface,
        onSurface: c.ink,
        surfaceContainer: c.surfaceContainer,
        surfaceContainerHighest: c.surfaceContainerHigh,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: c.surface,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      // Stroke-free filled inputs (exact DESIGN.md: #F1F5F4, 12px radius, 48px min height, zero stroke!)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceContainer,
        constraints: const BoxConstraints(minHeight: 48),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: noBorder,
        enabledBorder: noBorder,
        focusedBorder: noBorder,
        errorBorder: noBorder,
        focusedErrorBorder: noBorder,
        disabledBorder: noBorder,
        hintStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: .w400,
          color: c.muted.withValues(alpha: 0.72),
        ),
        errorStyle: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: .w500,
          color: c.error,
        ),
      ),
      // Only secondary/outlined buttons may carry a subtle 1px stroke
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.ink,
          backgroundColor: c.surface,
          minimumSize: const Size(48, 48),
          elevation: 0,
          side: BorderSide(color: c.buttonStroke, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: .w600,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.primary,
          foregroundColor: c.onPrimary,
          minimumSize: const Size(48, 48),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: .w600,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        showDragHandle: true,
        dragHandleColor: c.surfaceContainerHigh,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.ink,
        contentTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: .w500,
          color: c.surface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? c.primary : null,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? c.onPrimary : c.secondary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.primary
              : c.surfaceContainerHigh,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      extensions: [c],
    );
  }
}

extension HomeeyThemeContext on BuildContext {
  HomeeyColors get hc =>
      Theme.of(this).extension<HomeeyColors>() ?? HomeeyColors.light;
}
