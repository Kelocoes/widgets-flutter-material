import 'bloc/wrap_state.dart';
import 'package:flutter/material.dart';

class WrapCodeGenerator {
  static String generate(WrapConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Wrap(');
    if (state.direction != Axis.horizontal) {
      buffer.writeln('  direction: Axis.vertical,');
    }
    if (state.alignment != WrapAlignment.start) {
      buffer.writeln('  alignment: WrapAlignment.,');
    }
    if (state.spacing != 8.0) {
      buffer.writeln('  spacing: ,');
    }
    if (state.runAlignment != WrapAlignment.start) {
      buffer.writeln('  runAlignment: WrapAlignment.,');
    }
    if (state.runSpacing != 8.0) {
      buffer.writeln('  runSpacing: ,');
    }
    if (state.crossAxisAlignment != WrapCrossAlignment.start) {
      buffer.writeln('  crossAxisAlignment: WrapCrossAlignment.,');
    }
    buffer.writeln('  children: <Widget>[');
    for (int i = 1; i <= state.childCount; i++) {
      buffer.writeln('    Container(');
      buffer.writeln('      width: 60,');
      buffer.writeln('      height: 40,');
      buffer.writeln('      color: Colors.blue,');
      buffer.writeln('      child: Center(child: Text(\'\')),');
      buffer.writeln('    ),');
    }
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}