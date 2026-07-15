import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeConfigState extends Equatable {
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color surfaceColor;
  final Color textPrimaryColor;
  final Color textSecondaryColor;
  final Color successColor;
  final Color warningColor;
  final Color errorColor;
  final bool isDark;
  final String fontFamily;
  final double borderRadius;
  final double defaultPadding;
  final double cardMargin;
  final String activePage;

  const ThemeConfigState({
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.textPrimaryColor,
    required this.textSecondaryColor,
    required this.successColor,
    required this.warningColor,
    required this.errorColor,
    required this.isDark,
    required this.fontFamily,
    required this.borderRadius,
    required this.defaultPadding,
    required this.cardMargin,
    required this.activePage,
  });

  factory ThemeConfigState.initial() {
    return const ThemeConfigState(
      primaryColor: Color(0xFF38BDF8),
      secondaryColor: Color(0xFF818CF8),
      backgroundColor: Color(0xFF0F172A),
      surfaceColor: Color(0xFF1E293B),
      textPrimaryColor: Color(0xFFF8FAFC),
      textSecondaryColor: Color(0xFF94A3B8),
      successColor: Color(0xFF4ADE80),
      warningColor: Color(0xFFFBBF24),
      errorColor: Color(0xFFF87171),
      isDark: true,
      fontFamily: 'Inter',
      borderRadius: 16.0,
      defaultPadding: 16.0,
      cardMargin: 12.0,
      activePage: 'dashboard',
    );
  }

  ThemeConfigState copyWith({
    Color? primaryColor,
    Color? secondaryColor,
    Color? backgroundColor,
    Color? surfaceColor,
    Color? textPrimaryColor,
    Color? textSecondaryColor,
    Color? successColor,
    Color? warningColor,
    Color? errorColor,
    bool? isDark,
    String? fontFamily,
    double? borderRadius,
    double? defaultPadding,
    double? cardMargin,
    String? activePage,
  }) {
    return ThemeConfigState(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      textPrimaryColor: textPrimaryColor ?? this.textPrimaryColor,
      textSecondaryColor: textSecondaryColor ?? this.textSecondaryColor,
      successColor: successColor ?? this.successColor,
      warningColor: warningColor ?? this.warningColor,
      errorColor: errorColor ?? this.errorColor,
      isDark: isDark ?? this.isDark,
      fontFamily: fontFamily ?? this.fontFamily,
      borderRadius: borderRadius ?? this.borderRadius,
      defaultPadding: defaultPadding ?? this.defaultPadding,
      cardMargin: cardMargin ?? this.cardMargin,
      activePage: activePage ?? this.activePage,
    );
  }

  TextTheme getTextTheme() {
    switch (fontFamily.toLowerCase()) {
      case 'roboto':
        return GoogleFonts.robotoTextTheme();
      case 'poppins':
        return GoogleFonts.poppinsTextTheme();
      case 'montserrat':
        return GoogleFonts.montserratTextTheme();
      case 'jetbrains mono':
        return GoogleFonts.jetBrainsMonoTextTheme();
      case 'inter':
      default:
        return GoogleFonts.interTextTheme();
    }
  }

  @override
  List<Object?> get props => [
        primaryColor,
        secondaryColor,
        backgroundColor,
        surfaceColor,
        textPrimaryColor,
        textSecondaryColor,
        successColor,
        warningColor,
        errorColor,
        isDark,
        fontFamily,
        borderRadius,
        defaultPadding,
        cardMargin,
        activePage,
      ];
}
