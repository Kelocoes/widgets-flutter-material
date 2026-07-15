import 'package:flutter/material.dart';

class ThemePreset {
  final String name;
  final bool isDark;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color surfaceColor;
  final Color textPrimaryColor;
  final Color textSecondaryColor;
  final Color successColor;
  final Color warningColor;
  final Color errorColor;
  final String fontFamily;
  final double borderRadius;
  final double defaultPadding;
  final double cardMargin;

  const ThemePreset({
    required this.name,
    required this.isDark,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.textPrimaryColor,
    required this.textSecondaryColor,
    required this.successColor,
    required this.warningColor,
    required this.errorColor,
    required this.fontFamily,
    required this.borderRadius,
    required this.defaultPadding,
    required this.cardMargin,
  });
}

const List<ThemePreset> kThemePresets = [
  ThemePreset(
    name: 'Nordic',
    isDark: true,
    primaryColor: Color(0xFF38BDF8),
    secondaryColor: Color(0xFF818CF8),
    backgroundColor: Color(0xFF0F172A),
    surfaceColor: Color(0xFF1E293B),
    textPrimaryColor: Color(0xFFF8FAFC),
    textSecondaryColor: Color(0xFF94A3B8),
    successColor: Color(0xFF4ADE80),
    warningColor: Color(0xFFFBBF24),
    errorColor: Color(0xFFF87171),
    fontFamily: 'Inter',
    borderRadius: 16.0,
    defaultPadding: 16.0,
    cardMargin: 12.0,
  ),
  ThemePreset(
    name: 'Dracula',
    isDark: true,
    primaryColor: Color(0xFFBD93F9),
    secondaryColor: Color(0xFFFF79C6),
    backgroundColor: Color(0xFF282A36),
    surfaceColor: Color(0xFF383A59),
    textPrimaryColor: Color(0xFFF8F8F2),
    textSecondaryColor: Color(0xFF6272A4),
    successColor: Color(0xFF50FA7B),
    warningColor: Color(0xFFFFB86C),
    errorColor: Color(0xFFFF5555),
    fontFamily: 'JetBrains Mono',
    borderRadius: 8.0,
    defaultPadding: 16.0,
    cardMargin: 8.0,
  ),
  ThemePreset(
    name: 'Sunset',
    isDark: false,
    primaryColor: Color(0xFFEF4444),
    secondaryColor: Color(0xFFF97316),
    backgroundColor: Color(0xFFFFF7ED),
    surfaceColor: Color(0xFFFFFFFF),
    textPrimaryColor: Color(0xFF1C1917),
    textSecondaryColor: Color(0xFF78716C),
    successColor: Color(0xFF16A34A),
    warningColor: Color(0xFFD97706),
    errorColor: Color(0xFFDC2626),
    fontFamily: 'Poppins',
    borderRadius: 20.0,
    defaultPadding: 20.0,
    cardMargin: 16.0,
  ),
  ThemePreset(
    name: 'Emerald',
    isDark: true,
    primaryColor: Color(0xFF10B981),
    secondaryColor: Color(0xFF06B6D4),
    backgroundColor: Color(0xFF064E3B),
    surfaceColor: Color(0xFF065F46),
    textPrimaryColor: Color(0xFFECFDF5),
    textSecondaryColor: Color(0xFF6EE7B7),
    successColor: Color(0xFF34D399),
    warningColor: Color(0xFFFBBF24),
    errorColor: Color(0xFFF87171),
    fontFamily: 'Montserrat',
    borderRadius: 12.0,
    defaultPadding: 16.0,
    cardMargin: 10.0,
  ),
  ThemePreset(
    name: 'Light Classic',
    isDark: false,
    primaryColor: Color(0xFF6750A4),
    secondaryColor: Color(0xFF625B71),
    backgroundColor: Color(0xFFF8FAFC),
    surfaceColor: Color(0xFFFFFFFF),
    textPrimaryColor: Color(0xFF1C1B1F),
    textSecondaryColor: Color(0xFF49454F),
    successColor: Color(0xFF386A20),
    warningColor: Color(0xFF7C5800),
    errorColor: Color(0xFFB3261E),
    fontFamily: 'Roboto',
    borderRadius: 12.0,
    defaultPadding: 16.0,
    cardMargin: 12.0,
  ),
];
