import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
 
  static const Color primary = Color(0xFF834B55);
  static const Color primaryContainer = Color(0xFFFFB6C1);
  static const Color onPrimaryContainer = Color(0xFF65323C);
  static const Color secondary = Color(0xFF63595D);
  static const Color secondaryContainer = Color(0xFFEDDFE4);
  static const Color surface = Color(0xFFF6F6F6);
  static const Color surfaceContainerLow = Color(0xFFF0F1F1);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF2D2F2F);
  static const Color onSurface = Color(0xFF2D2F2F);
  static const Color onSurfaceVariant = Color(0xFF5A5C5C);
  static const Color outlineVariant = Color(0xFFACADAD);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        onPrimary: const Color(0xFFFFEFF0),
        primaryContainer: primaryContainer,
        onPrimaryContainer: const Color(0xFF65323C),
        secondary: secondary,
        onSecondary: const Color(0xFFFEEFF4),
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: const Color(0xFF594F53),
        surface: surface,
        onSurface: onSurface,
        outlineVariant: outlineVariant.withValues(alpha: 0.15),
      ),
      scaffoldBackgroundColor: surface,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontSize: 56,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.02,
          color: onBackground,
        ),
        headlineLarge: GoogleFonts.plusJakartaSans(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.02,
          color: onBackground,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.02,
          color: onBackground,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: onBackground,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: onBackground,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: onSurfaceVariant,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
          color: onSurfaceVariant,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
    );
  }

  static const Gradient signatureGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryContainer],
  );
}
