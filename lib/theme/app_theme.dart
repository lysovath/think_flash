import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const cream = Color(0xFFF7F2E9);
  static const warmWhite = Color(0xFFFFFDF9);
  static const ink = Color(0xFF18181B);
  static const inkMuted = Color(0xFF57534E);

  static const teal = Color(0xFF1A6B63);
  static const tealLight = Color(0xFFD6F1EC);
  static const tangerine = Color(0xFFF97316);
  static const tangerineSoft = Color(0xFFFFEDD5);
  static const yellow = Color(0xFFFACC15);
  static const yellowSoft = Color(0xFFFEF9C3);
  static const sky = Color(0xFF38BDF8);
  static const skyDark = Color(0xFF0284C7);
  static const skySoft = Color(0xFFE0F2FE);
  static const coral = Color(0xFFEF4444);
  static const coralSoft = Color(0xFFFEE2E2);
  static const mint = Color(0xFF10B981);
  static const mintSoft = Color(0xFFD1FAE5);
  static const lavender = Color(0xFF8B5CF6);
  static const lavenderSoft = Color(0xFFEDE9FE);

  static const lightCard = warmWhite;
  static const lightBorder = ink;
  static const lightSubtext = inkMuted;
  static const darkCard = warmWhite;
  static const darkBorder = ink;
  static const darkText = ink;
  static const darkSubtext = inkMuted;
  static const darkBg = cream;
}

class AppText {
  static TextStyle display(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w800,
    double height = 1.08,
  }) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: size >= 24 ? -0.9 : -0.4,
      height: height,
      color: color,
    );
  }

  static TextStyle body(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w500,
    double height = 1.4,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
    );
  }
}

class AppTheme {
  static BoxDecoration chunkyCard(
    bool isDark, {
    Color? color,
    Color? borderColor,
    double radius = 22,
    double shadowOffset = 0,
  }) {
    return BoxDecoration(
      color: color ?? AppColors.warmWhite,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: borderColor ?? AppColors.ink, width: 1.2),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, [double width = 1.2]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: const ColorScheme.light(
        primary: AppColors.teal,
        secondary: AppColors.tangerine,
        surface: AppColors.warmWhite,
        onSurface: AppColors.ink,
      ),
      cardColor: AppColors.warmWhite,
      dividerColor: AppColors.ink,
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cream,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: _inputBorder(AppColors.ink),
        enabledBorder: _inputBorder(AppColors.ink),
        focusedBorder: _inputBorder(AppColors.teal, 1.8),
      ),
    );
  }

  static Color tagBg(int index, bool isDark) {
    const colors = [
      AppColors.tealLight,
      AppColors.yellowSoft,
      AppColors.tangerineSoft,
      AppColors.lavenderSoft,
      AppColors.skySoft,
    ];
    return colors[index % colors.length];
  }

  static Color tagText(int index, bool isDark) {
    const colors = [
      AppColors.teal,
      Color(0xFF92400E),
      Color(0xFFC2410C),
      Color(0xFF6D28D9),
      AppColors.skyDark,
    ];
    return colors[index % colors.length];
  }
}
