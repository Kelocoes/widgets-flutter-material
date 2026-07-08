import 'package:flutter/material.dart';

/// Shared utility for all widget code generators.
///
/// Centralises string-conversion helpers that were previously duplicated
/// verbatim in every *_code.dart generator file.
class CodeGenUtils {
  CodeGenUtils._(); // Prevent instantiation

  // ---------------------------------------------------------------------------
  // Color
  // ---------------------------------------------------------------------------

  /// Converts a Flutter [Color] to its Dart source representation.
  ///
  /// Checks well-known named [Colors] constants first; falls back to the
  /// `Color(0xAARRGGBB)` hex literal format.
  static String colorToString(Color color) {
    if (color == Colors.blue) return 'Colors.blue';
    if (color == Colors.red) return 'Colors.red';
    if (color == Colors.green) return 'Colors.green';
    if (color == Colors.yellow) return 'Colors.yellow';
    if (color == Colors.orange) return 'Colors.orange';
    if (color == Colors.purple) return 'Colors.purple';
    if (color == Colors.pink) return 'Colors.pink';
    if (color == Colors.teal) return 'Colors.teal';
    if (color == Colors.white) return 'Colors.white';
    if (color == Colors.black) return 'Colors.black';
    if (color == Colors.transparent) return 'Colors.transparent';
    return 'Color(0xFF${color.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
  }

  // ---------------------------------------------------------------------------
  // Alignment
  // ---------------------------------------------------------------------------

  /// Converts an [Alignment] constant to its Dart source representation.
  static String alignmentToString(Alignment alignment) {
    if (alignment == Alignment.topLeft) return 'Alignment.topLeft';
    if (alignment == Alignment.topCenter) return 'Alignment.topCenter';
    if (alignment == Alignment.topRight) return 'Alignment.topRight';
    if (alignment == Alignment.centerLeft) return 'Alignment.centerLeft';
    if (alignment == Alignment.center) return 'Alignment.center';
    if (alignment == Alignment.centerRight) return 'Alignment.centerRight';
    if (alignment == Alignment.bottomLeft) return 'Alignment.bottomLeft';
    if (alignment == Alignment.bottomCenter) return 'Alignment.bottomCenter';
    if (alignment == Alignment.bottomRight) return 'Alignment.bottomRight';
    return 'Alignment.center';
  }

  // ---------------------------------------------------------------------------
  // TextAlign
  // ---------------------------------------------------------------------------

  /// Converts a [TextAlign] value to its Dart source representation.
  static String textAlignToString(TextAlign align) {
    switch (align) {
      case TextAlign.left:
        return 'TextAlign.left';
      case TextAlign.right:
        return 'TextAlign.right';
      case TextAlign.center:
        return 'TextAlign.center';
      case TextAlign.justify:
        return 'TextAlign.justify';
      case TextAlign.start:
        return 'TextAlign.start';
      case TextAlign.end:
        return 'TextAlign.end';
    }
  }

  // ---------------------------------------------------------------------------
  // TextOverflow
  // ---------------------------------------------------------------------------

  /// Converts a [TextOverflow] value to its Dart source representation.
  static String textOverflowToString(TextOverflow overflow) {
    switch (overflow) {
      case TextOverflow.clip:
        return 'TextOverflow.clip';
      case TextOverflow.fade:
        return 'TextOverflow.fade';
      case TextOverflow.ellipsis:
        return 'TextOverflow.ellipsis';
      case TextOverflow.visible:
        return 'TextOverflow.visible';
    }
  }

  // ---------------------------------------------------------------------------
  // TextDecoration
  // ---------------------------------------------------------------------------

  /// Converts a [TextDecoration] value to its Dart source representation.
  static String textDecorationToString(TextDecoration dec) {
    if (dec == TextDecoration.none) return 'TextDecoration.none';
    if (dec == TextDecoration.underline) return 'TextDecoration.underline';
    if (dec == TextDecoration.lineThrough) return 'TextDecoration.lineThrough';
    if (dec == TextDecoration.overline) return 'TextDecoration.overline';
    return 'TextDecoration.none';
  }

  // ---------------------------------------------------------------------------
  // FontWeight
  // ---------------------------------------------------------------------------

  /// Converts a [FontWeight] value to its Dart source representation.
  static String fontWeightToString(FontWeight weight) {
    if (weight == FontWeight.w100) return 'FontWeight.w100';
    if (weight == FontWeight.w200) return 'FontWeight.w200';
    if (weight == FontWeight.w300) return 'FontWeight.w300';
    if (weight == FontWeight.w400) return 'FontWeight.normal';
    if (weight == FontWeight.w500) return 'FontWeight.w500';
    if (weight == FontWeight.w600) return 'FontWeight.w600';
    if (weight == FontWeight.w700) return 'FontWeight.bold';
    if (weight == FontWeight.w800) return 'FontWeight.w800';
    if (weight == FontWeight.w900) return 'FontWeight.w900';
    return 'FontWeight.normal';
  }
}
