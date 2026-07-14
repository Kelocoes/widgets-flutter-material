import 'bloc/navigation_bar_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class NavigationBarCodeGenerator {
  static String generate(NavigationBarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('NavigationBar(');
    buffer.writeln('  selectedIndex: ${state.selectedIndex},');
    buffer.writeln('  onDestinationSelected: (int index) {');
    buffer.writeln('    // Update selectedIndex state');
    buffer.writeln('  },');

    if (state.labelBehavior != NavigationDestinationLabelBehavior.alwaysShow) {
      buffer.writeln('  labelBehavior: NavigationDestinationLabelBehavior.${state.labelBehavior.name},');
    }

    if (state.height != null) {
      buffer.writeln('  height: ${state.height!.toStringAsFixed(1)},');
    }

    if (state.elevation != null) {
      buffer.writeln('  elevation: ${state.elevation!.toStringAsFixed(1)},');
    }

    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }

    if (state.indicatorColor != null) {
      buffer.writeln('  indicatorColor: ${CodeGenUtils.colorToString(state.indicatorColor!)},');
    }

    buffer.writeln('  destinations: const [');
    buffer.writeln('    NavigationDestination(');
    buffer.writeln('      icon: Icon(Icons.home_outlined),');
    buffer.writeln('      selectedIcon: Icon(Icons.home_rounded),');
    buffer.writeln('      label: \'Home\',');
    buffer.writeln('    ),');
    buffer.writeln('    NavigationDestination(');
    buffer.writeln('      icon: Icon(Icons.search_outlined),');
    buffer.writeln('      selectedIcon: Icon(Icons.search_rounded),');
    buffer.writeln('      label: \'Search\',');
    buffer.writeln('    ),');
    buffer.writeln('    NavigationDestination(');
    buffer.writeln('      icon: Icon(Icons.person_outlined),');
    buffer.writeln('      selectedIcon: Icon(Icons.person_rounded),');
    buffer.writeln('      label: \'Profile\',');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
