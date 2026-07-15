import 'package:flutter/material.dart';
import '../models/theme_preset.dart';

abstract class ThemeConfigEvent {
  const ThemeConfigEvent();
}

class UpdatePrimaryColor extends ThemeConfigEvent {
  final Color color;
  const UpdatePrimaryColor(this.color);
}

class UpdateSecondaryColor extends ThemeConfigEvent {
  final Color color;
  const UpdateSecondaryColor(this.color);
}

class UpdateBackgroundColor extends ThemeConfigEvent {
  final Color color;
  const UpdateBackgroundColor(this.color);
}

class UpdateSurfaceColor extends ThemeConfigEvent {
  final Color color;
  const UpdateSurfaceColor(this.color);
}

class UpdateTextPrimaryColor extends ThemeConfigEvent {
  final Color color;
  const UpdateTextPrimaryColor(this.color);
}

class UpdateTextSecondaryColor extends ThemeConfigEvent {
  final Color color;
  const UpdateTextSecondaryColor(this.color);
}

class UpdateSuccessColor extends ThemeConfigEvent {
  final Color color;
  const UpdateSuccessColor(this.color);
}

class UpdateWarningColor extends ThemeConfigEvent {
  final Color color;
  const UpdateWarningColor(this.color);
}

class UpdateErrorColor extends ThemeConfigEvent {
  final Color color;
  const UpdateErrorColor(this.color);
}

class ToggleBrightness extends ThemeConfigEvent {
  const ToggleBrightness();
}

class UpdateFontFamily extends ThemeConfigEvent {
  final String fontFamily;
  const UpdateFontFamily(this.fontFamily);
}

class UpdateBorderRadius extends ThemeConfigEvent {
  final double borderRadius;
  const UpdateBorderRadius(this.borderRadius);
}

class UpdateDefaultPadding extends ThemeConfigEvent {
  final double defaultPadding;
  const UpdateDefaultPadding(this.defaultPadding);
}

class UpdateCardMargin extends ThemeConfigEvent {
  final double cardMargin;
  const UpdateCardMargin(this.cardMargin);
}

class UpdateActivePage extends ThemeConfigEvent {
  final String activePage;
  const UpdateActivePage(this.activePage);
}

class ResetTheme extends ThemeConfigEvent {
  const ResetTheme();
}

class ApplyPreset extends ThemeConfigEvent {
  final ThemePreset preset;
  const ApplyPreset(this.preset);
}

