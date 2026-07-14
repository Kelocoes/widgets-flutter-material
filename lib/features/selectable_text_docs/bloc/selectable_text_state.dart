import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SelectableTextConfigState extends Equatable {
  final String text;
  final bool showCursor;
  final double cursorWidth;
  final double? cursorHeight;
  final Color? cursorColor;
  final double fontSize;
  final FontWeight fontWeight;
  final FontStyle fontStyle;
  final Color? textColor;
  final TextAlign textAlign;
  final int? maxLines;

  const SelectableTextConfigState({
    this.text = 'This is selectable text. Double tap or drag selection handles to select parts of this paragraph.',
    this.showCursor = false,
    this.cursorWidth = 2.0,
    this.cursorHeight,
    this.cursorColor,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.textColor,
    this.textAlign = TextAlign.start,
    this.maxLines,
  });

  SelectableTextConfigState copyWith({
    String? text,
    bool? showCursor,
    double? cursorWidth,
    double? cursorHeight,
    Color? cursorColor,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? textColor,
    TextAlign? textAlign,
    int? maxLines,
    bool nullCursorHeight = false,
    bool nullCursorColor = false,
    bool nullTextColor = false,
    bool nullMaxLines = false,
  }) {
    return SelectableTextConfigState(
      text: text ?? this.text,
      showCursor: showCursor ?? this.showCursor,
      cursorWidth: cursorWidth ?? this.cursorWidth,
      cursorHeight: nullCursorHeight ? null : (cursorHeight ?? this.cursorHeight),
      cursorColor: nullCursorColor ? null : (cursorColor ?? this.cursorColor),
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
      textColor: nullTextColor ? null : (textColor ?? this.textColor),
      textAlign: textAlign ?? this.textAlign,
      maxLines: nullMaxLines ? null : (maxLines ?? this.maxLines),
    );
  }

  @override
  List<Object?> get props => [
        text,
        showCursor,
        cursorWidth,
        cursorHeight,
        cursorColor,
        fontSize,
        fontWeight,
        fontStyle,
        textColor,
        textAlign,
        maxLines,
      ];
}
