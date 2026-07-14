import 'bloc/bottom_app_bar_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class BottomAppBarCodeGenerator {
  static String generate(BottomAppBarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Scaffold(');
    if (state.showFab) {
      buffer.writeln('  floatingActionButton: FloatingActionButton(');
      buffer.writeln('    onPressed: () {},');
      buffer.writeln('    child: const Icon(Icons.add),');
      buffer.writeln('  ),');
      if (state.hasNotch) {
        buffer.writeln('  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,');
      } else {
        buffer.writeln('  floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,');
      }
    }
    buffer.writeln('  bottomNavigationBar: BottomAppBar(');
    if (state.color != null) {
      buffer.writeln('    color: ${CodeGenUtils.colorToString(state.color!)},');
    }
    if (state.elevation != 3.0) {
      buffer.writeln('    elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.height != 80.0) {
      buffer.writeln('    height: ${state.height.toStringAsFixed(1)},');
    }
    if (state.clipBehavior != Clip.none) {
      buffer.writeln('    clipBehavior: ${state.clipBehavior},');
    }
    if (state.showFab && state.hasNotch) {
      buffer.writeln('    shape: const CircularNotchedRectangle(),');
      if (state.notchMargin != 4.0) {
        buffer.writeln('    notchMargin: ${state.notchMargin.toStringAsFixed(1)},');
      }
    }
    buffer.writeln('    child: Row(');
    buffer.writeln('      mainAxisAlignment: MainAxisAlignment.spaceBetween,');
    buffer.writeln('      children: [');
    buffer.writeln('        IconButton(');
    buffer.writeln('          icon: const Icon(Icons.menu),');
    buffer.writeln('          onPressed: () {},');
    buffer.writeln('        ),');
    buffer.writeln('        IconButton(');
    buffer.writeln('          icon: const Icon(Icons.search),');
    buffer.writeln('          onPressed: () {},');
    buffer.writeln('        ),');
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('  ),');
    buffer.write(')');
    return buffer.toString();
  }
}
