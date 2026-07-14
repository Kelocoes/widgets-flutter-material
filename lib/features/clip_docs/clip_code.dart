import 'bloc/clip_state.dart';
import 'package:flutter/material.dart';

class ClipCodeGenerator {
  static String generate(ClipConfigState state) {
    final buffer = StringBuffer();
    if (state.clipType == ClipType.rrect) {
      buffer.writeln('ClipRRect(');
      if (state.borderRadius != 16.0) {
        buffer.writeln('  borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(1)}),');
      }
      if (state.clipBehavior != Clip.antiAlias) {
        buffer.writeln('  clipBehavior: ${state.clipBehavior},');
      }
      buffer.writeln('  child: Container(');
      buffer.writeln('    width: 200,');
      buffer.writeln('    height: 200,');
      buffer.writeln('    color: Colors.blue,');
      buffer.writeln('  ),');
      buffer.write(')');
    } else {
      buffer.writeln('ClipOval(');
      if (state.clipBehavior != Clip.antiAlias) {
        buffer.writeln('  clipBehavior: ${state.clipBehavior},');
      }
      buffer.writeln('  child: Container(');
      buffer.writeln('    width: 200,');
      buffer.writeln('    height: 200,');
      buffer.writeln('    color: Colors.blue,');
      buffer.writeln('  ),');
      buffer.write(')');
    }
    return buffer.toString();
  }
}
