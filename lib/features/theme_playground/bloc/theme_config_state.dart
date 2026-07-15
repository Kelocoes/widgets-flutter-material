import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeConfigState extends Equatable {
  final Color seedColor;
  final bool isDark;
  final String fontFamily;
  final double borderRadius;
  final double defaultPadding;
  final double cardMargin;
  final String activePage;

  const ThemeConfigState({
    required this.seedColor,
    required this.isDark,
    required this.fontFamily,
    required this.borderRadius,
    required this.defaultPadding,
    required this.cardMargin,
    required this.activePage,
  });

  factory ThemeConfigState.initial() {
    return const ThemeConfigState(
      seedColor: Color(0xFF6750A4),
      isDark: true,
      fontFamily: 'Inter',
      borderRadius: 12.0,
      defaultPadding: 16.0,
      cardMargin: 12.0,
      activePage: 'dashboard',
    );
  }

  ThemeConfigState copyWith({
    Color? seedColor,
    bool? isDark,
    String? fontFamily,
    double? borderRadius,
    double? defaultPadding,
    double? cardMargin,
    String? activePage,
  }) {
    return ThemeConfigState(
      seedColor: seedColor ?? this.seedColor,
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
        seedColor,
        isDark,
        fontFamily,
        borderRadius,
        defaultPadding,
        cardMargin,
        activePage,
      ];
}
