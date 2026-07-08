import 'package:flutter/material.dart';
import 'bloc/card_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class CardCodeGenerator {
  static String generate(CardConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Card(');

    if (state.elevation != 4.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.shadowColor != Colors.black) {
      buffer.writeln('  shadowColor: ${CodeGenUtils.colorToString(state.shadowColor)},');
    }
    if (state.color != Colors.white) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color)},');
    }
    if (state.clipBehavior != Clip.none) {
      buffer.writeln('  clipBehavior: ${state.clipBehavior},');
    }
    if (state.marginAll != 16.0) {
      buffer.writeln('  margin: const EdgeInsets.all(${state.marginAll.toStringAsFixed(0)}),');
    }
    if (state.borderRadius != 12.0) {
      buffer.writeln('  shape: RoundedRectangleBorder(');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('  ),');
    }

    buffer.writeln('  child: const Padding(');
    buffer.writeln('    padding: EdgeInsets.all(16.0),');
    buffer.writeln('    child: Column(');
    buffer.writeln('      mainAxisSize: MainAxisSize.min,');
    buffer.writeln('      children: [');
    buffer.writeln('        Text(\'Card Content\'),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('  ),');

    buffer.write(')');
    return buffer.toString();
  }
}
