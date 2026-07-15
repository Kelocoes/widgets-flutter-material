import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/theme_preset.dart';
import 'theme_config_event.dart';
import 'theme_config_state.dart';

class ThemeConfigBloc extends Bloc<ThemeConfigEvent, ThemeConfigState> {
  ThemeConfigBloc() : super(ThemeConfigState.initial()) {
    on<ApplyPreset>((event, emit) {
      ThemePreset p = event.preset;
      emit(state.copyWith(
        isDark: p.isDark,
        primaryColor: p.primaryColor,
        secondaryColor: p.secondaryColor,
        backgroundColor: p.backgroundColor,
        surfaceColor: p.surfaceColor,
        textPrimaryColor: p.textPrimaryColor,
        textSecondaryColor: p.textSecondaryColor,
        successColor: p.successColor,
        warningColor: p.warningColor,
        errorColor: p.errorColor,
        fontFamily: p.fontFamily,
        borderRadius: p.borderRadius,
        defaultPadding: p.defaultPadding,
        cardMargin: p.cardMargin,
      ));
    });

    on<UpdatePrimaryColor>((event, emit) {
      emit(state.copyWith(primaryColor: event.color));
    });

    on<UpdateSecondaryColor>((event, emit) {
      emit(state.copyWith(secondaryColor: event.color));
    });

    on<UpdateBackgroundColor>((event, emit) {
      emit(state.copyWith(backgroundColor: event.color));
    });

    on<UpdateSurfaceColor>((event, emit) {
      emit(state.copyWith(surfaceColor: event.color));
    });

    on<UpdateTextPrimaryColor>((event, emit) {
      emit(state.copyWith(textPrimaryColor: event.color));
    });

    on<UpdateTextSecondaryColor>((event, emit) {
      emit(state.copyWith(textSecondaryColor: event.color));
    });

    on<UpdateSuccessColor>((event, emit) {
      emit(state.copyWith(successColor: event.color));
    });

    on<UpdateWarningColor>((event, emit) {
      emit(state.copyWith(warningColor: event.color));
    });

    on<UpdateErrorColor>((event, emit) {
      emit(state.copyWith(errorColor: event.color));
    });

    on<ToggleBrightness>((event, emit) {
      final newIsDark = !state.isDark;
      if (newIsDark) {
        emit(state.copyWith(
          isDark: true,
          primaryColor: const Color(0xFF38BDF8),
          secondaryColor: const Color(0xFF818CF8),
          backgroundColor: const Color(0xFF0F172A),
          surfaceColor: const Color(0xFF1E293B),
          textPrimaryColor: const Color(0xFFF8FAFC),
          textSecondaryColor: const Color(0xFF94A3B8),
          successColor: const Color(0xFF4ADE80),
          warningColor: const Color(0xFFFBBF24),
          errorColor: const Color(0xFFF87171),
        ));
      } else {
        emit(state.copyWith(
          isDark: false,
          primaryColor: const Color(0xFF0284C7),
          secondaryColor: const Color(0xFF4F46E5),
          backgroundColor: const Color(0xFFF8FAFC),
          surfaceColor: const Color(0xFFFFFFFF),
          textPrimaryColor: const Color(0xFF0F172A),
          textSecondaryColor: const Color(0xFF475569),
          successColor: const Color(0xFF16A34A),
          warningColor: const Color(0xFFD97706),
          errorColor: const Color(0xFFDC2626),
        ));
      }
    });

    on<UpdateFontFamily>((event, emit) {
      emit(state.copyWith(fontFamily: event.fontFamily));
    });

    on<UpdateBorderRadius>((event, emit) {
      emit(state.copyWith(borderRadius: event.borderRadius));
    });

    on<UpdateDefaultPadding>((event, emit) {
      emit(state.copyWith(defaultPadding: event.defaultPadding));
    });

    on<UpdateCardMargin>((event, emit) {
      emit(state.copyWith(cardMargin: event.cardMargin));
    });

    on<UpdateActivePage>((event, emit) {
      emit(state.copyWith(activePage: event.activePage));
    });

    on<ResetTheme>((event, emit) {
      emit(ThemeConfigState.initial());
    });
  }
}
