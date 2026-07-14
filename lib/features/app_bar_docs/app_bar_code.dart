import 'bloc/app_bar_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart'; // Required for Colors constants comparisons

class AppBarCodeGenerator {
  static String generate(AppBarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('AppBar(');

    if (state.title.isNotEmpty) {
      buffer.writeln('  title: Text(\'${state.title}\'),');
    }
    if (state.centerTitle) {
      buffer.writeln('  centerTitle: true,');
    }
    if (state.elevation != 0.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.toolbarHeight != 56.0) {
      buffer.writeln('  toolbarHeight: ${state.toolbarHeight.toStringAsFixed(1)},');
    }
    if (state.titleSpacing != 16.0) {
      buffer.writeln('  titleSpacing: ${state.titleSpacing.toStringAsFixed(1)},');
    }
    if (state.backgroundColor != Colors.blue) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }
    if (state.foregroundColor != Colors.white) {
      buffer.writeln('  foregroundColor: ${CodeGenUtils.colorToString(state.foregroundColor)},');
    }
    if (state.shadowColor != Colors.transparent) {
      buffer.writeln('  shadowColor: ${CodeGenUtils.colorToString(state.shadowColor)},');
    }

    if (state.showLeading) {
      buffer.writeln('  leading: const Icon(Icons.menu),');
    } else {
      buffer.writeln('  automaticallyImplyLeading: false,');
    }

    if (state.showActions) {
      buffer.writeln('  actions: const [');
      buffer.writeln('    Icon(Icons.search),');
      buffer.writeln('    Icon(Icons.more_vert),');
      buffer.writeln('  ],');
    }

    buffer.write(')');
    return buffer.toString();
  }
}