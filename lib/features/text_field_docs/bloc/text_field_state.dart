import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TextFieldConfigState extends Equatable {
  final String labelText;
  final String helperText;
  final String hintText;
  final String borderType; // 'UnderlineInputBorder', 'OutlineInputBorder'
  final bool obscureText;
  final String keyboardType; // 'text', 'number', 'emailAddress'
  final int maxLines;
  final bool enabled;
  final bool filled;
  final Color? fillColor;

  const TextFieldConfigState({
    this.labelText = 'Label',
    this.helperText = '',
    this.hintText = '',
    this.borderType = 'UnderlineInputBorder',
    this.obscureText = false,
    this.keyboardType = 'text',
    this.maxLines = 1,
    this.enabled = true,
    this.filled = false,
    this.fillColor,
  });

  TextFieldConfigState copyWith({
    String? labelText,
    String? helperText,
    String? hintText,
    String? borderType,
    bool? obscureText,
    String? keyboardType,
    int? maxLines,
    bool? enabled,
    bool? filled,
    Color? fillColor,
    bool nullFillColor = false,
  }) {
    return TextFieldConfigState(
      labelText: labelText ?? this.labelText,
      helperText: helperText ?? this.helperText,
      hintText: hintText ?? this.hintText,
      borderType: borderType ?? this.borderType,
      obscureText: obscureText ?? this.obscureText,
      keyboardType: keyboardType ?? this.keyboardType,
      maxLines: maxLines ?? this.maxLines,
      enabled: enabled ?? this.enabled,
      filled: filled ?? this.filled,
      fillColor: nullFillColor ? null : (fillColor ?? this.fillColor),
    );
  }

  @override
  List<Object?> get props => [
        labelText,
        helperText,
        hintText,
        borderType,
        obscureText,
        keyboardType,
        maxLines,
        enabled,
        filled,
        fillColor,
      ];
}
