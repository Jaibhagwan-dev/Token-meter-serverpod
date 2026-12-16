// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens and formatting utilities for Token Meter.
class TokenMeterTheme {
  static const Color bgCanvas = Color(0xFF0A0F1A);
  static const Color bgSurface = Color(0xFF111827);
  static const Color bgElevated = Color(0xFF182234);
  static const Color borderSubtle = Color(0xFF243047);

  static const Color textPrimary = Color(0xFFF3F6FC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  static const Color accentEmerald = Color(0xFF10B981);
  static const Color accentCyan = Color(0xFF38BDF8);
  static const Color accentViolet = Color(0xFF8B5CF6);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color accentRose = Color(0xFFF43F5E);

  static ThemeData buildTheme() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bgCanvas,
      colorScheme: const ColorScheme.dark(
        primary: accentEmerald,
        secondary: accentCyan,
        surface: bgSurface,
        error: accentRose,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      cardTheme: CardThemeData(
        color: bgSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: borderSubtle),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: bgElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: accentEmerald, width: 1.5),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: bgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: borderSubtle),
        ),
      ),
    );
  }

  static TextStyle mono({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w600,
    Color color = textPrimary,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static BoxDecoration cardDecoration({Color? borderColor}) {
    return BoxDecoration(
      color: bgSurface,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: borderColor ?? borderSubtle),
    );
  }
}

/// Formats token counts cleanly (e.g. `1.28M`, `42.6K`, `850`).
String formatTokens(int tokens) {
  if (tokens >= 1000000) {
    return '${(tokens / 1000000).toStringAsFixed(2)}M';
  }
  if (tokens >= 1000) {
    return '${(tokens / 1000).toStringAsFixed(1)}K';
  }
  return '$tokens';
}

/// Formats USD currency values cleanly based on magnitude.
String formatUsd(double usd) {
  if (usd == 0) return r'$0.00';
  if (usd < 0.01) return '\$${usd.toStringAsFixed(4)}';
  return '\$${usd.toStringAsFixed(2)}';
}

/// Converts machine waste flag keys into readable labels.
String formatWasteFlag(String flag) {
  switch (flag) {
    case 'repeated_context':
      return 'Repeated Context';
    case 'high_context_ratio':
      return 'High Context Ratio';
    case 'oversized_prompt':
      return 'Oversized Prompt';
    case 'usage_spike':
      return 'Usage Spike';
    case 'suboptimal_model_tier':
      return 'Model Rightsizing';
    default:
      return flag;
  }
}
