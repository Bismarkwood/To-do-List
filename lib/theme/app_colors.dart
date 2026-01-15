import 'package:flutter/material.dart';

class AppColors {
  // Primary gradient colors - Modern purple to blue
  static const primaryStart = Color(0xFF8B5CF6);
  static const primaryEnd = Color(0xFF3B82F6);
  
  // Accent colors
  static const accentPink = Color(0xFFEC4899);
  static const accentOrange = Color(0xFFF97316);
  
  // Background colors
  static const bgDark = Color(0xFF0F172A);
  static const bgMedium = Color(0xFF1E293B);
  static const bgLight = Color(0xFF334155);
  
  // Surface colors with glassmorphism
  static const surfaceDark = Color(0x40334155);
  static const surfaceLight = Color(0x60475569);
  
  // Text colors
  static const textPrimary = Color(0xFFF1F5F9);
  static const textSecondary = Color(0xFFCBD5E1);
  static const textMuted = Color(0xFF94A3B8);
  
  // Status colors
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);
  
  // Gradient
  static const primaryGradient = LinearGradient(
    colors: [primaryStart, primaryEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const accentGradient = LinearGradient(
    colors: [accentPink, accentOrange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

extension GradientExt on Gradient {
  Gradient scale(double opacity) {
    if (this is LinearGradient) {
      final lg = this as LinearGradient;
      return LinearGradient(
        colors: lg.colors.map((c) => c.withValues(alpha: opacity)).toList(),
        stops: lg.stops,
        begin: lg.begin,
        end: lg.end,
        tileMode: lg.tileMode,
        transform: lg.transform,
      );
    }
    // Fallback for other usage if needed, or implement for Radial/Sweep
    return this;
  }
}
