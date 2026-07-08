import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TextConfigState extends Equatable {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final bool isItalic;
  final TextAlign textAlign;
  final TextOverflow overflow;
  final int maxLines;
  final bool hasMaxLines;
  final double letterSpacing;
  final TextDecoration decoration;

  const TextConfigState({
    this.text = 'Hello World',
    this.fontSize = 14,
    this.fontWeight = FontWeight.w400,
    this.color = Colors.black,
    this.isItalic = false,
    this.textAlign = TextAlign.start,
    this.overflow = TextOverflow.clip,
    this.maxLines = 1,
    this.hasMaxLines = false,
    this.letterSpacing = 0,
    this.decoration = TextDecoration.none,
  });

  TextConfigState copyWith({
    String? text,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    bool? isItalic,
    TextAlign? textAlign,
    TextOverflow? overflow,
    int? maxLines,
    bool? hasMaxLines,
    double? letterSpacing,
    TextDecoration? decoration,
  }) {
    return TextConfigState(
      text: text ?? this.text,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      color: color ?? this.color,
      isItalic: isItalic ?? this.isItalic,
      textAlign: textAlign ?? this.textAlign,
      overflow: overflow ?? this.overflow,
      maxLines: maxLines ?? this.maxLines,
      hasMaxLines: hasMaxLines ?? this.hasMaxLines,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      decoration: decoration ?? this.decoration,
    );
  }

  @override
  List<Object?> get props => [
        text,
        fontSize,
        fontWeight,
        color,
        isItalic,
        textAlign,
        overflow,
        maxLines,
        hasMaxLines,
        letterSpacing,
        decoration,
      ];
}
