import 'package:flutter/material.dart';

abstract class ThemeConfigEvent {
  const ThemeConfigEvent();
}

class UpdateSeedColor extends ThemeConfigEvent {
  final Color color;
  const UpdateSeedColor(this.color);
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
