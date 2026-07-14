import 'bloc/navigation_rail_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class NavigationRailCodeGenerator {
  static String generate(NavigationRailConfigState state) {
    final buffer = StringBuffer();

    final hasThemeWrapper = state.indicatorColor != null;

    if (hasThemeWrapper) {
      buffer.writeln('Theme(');
      buffer.writeln('  data: Theme.of(context).copyWith(');
      buffer.writeln('    navigationRailTheme: const NavigationRailThemeData(');
      buffer.writeln('      indicatorColor: ${CodeGenUtils.colorToString(state.indicatorColor!)},');
      buffer.writeln('    ),');
      buffer.writeln('  ),');
      buffer.writeln('  child: NavigationRail(');
    } else {
      buffer.writeln('NavigationRail(');
    }

    final indent = hasThemeWrapper ? '    ' : '  ';

    buffer.writeln('${indent}selectedIndex: ${state.selectedIndex},');
    buffer.writeln('${indent}onDestinationSelected: (int index) {');
    buffer.writeln('$indent  // Update selectedIndex state');
    buffer.writeln('$indent},');

    if (state.extended) {
      buffer.writeln('${indent}extended: true,');
    } else if (state.labelType != NavigationRailLabelType.all) {
      buffer.writeln('${indent}labelType: NavigationRailLabelType.${state.labelType.name},');
    }

    if (state.groupAlignment != -1.0) {
      buffer.writeln('${indent}groupAlignment: ${state.groupAlignment},');
    }

    if (state.elevation != null) {
      buffer.writeln('${indent}elevation: ${state.elevation!.toStringAsFixed(1)},');
    }

    if (state.minWidth != null) {
      buffer.writeln('${indent}minWidth: ${state.minWidth!.toStringAsFixed(1)},');
    }

    if (state.minExtendedWidth != null) {
      buffer.writeln('${indent}minExtendedWidth: ${state.minExtendedWidth!.toStringAsFixed(1)},');
    }

    if (state.backgroundColor != null) {
      buffer.writeln('${indent}backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }

    buffer.writeln('${indent}destinations: const [');
    buffer.writeln('$indent  NavigationRailDestination(');
    buffer.writeln('$indent    icon: Icon(Icons.home_outlined),');
    buffer.writeln('$indent    selectedIcon: Icon(Icons.home_rounded),');
    buffer.writeln('$indent    label: Text(\'Home\'),');
    buffer.writeln('$indent  ),');
    buffer.writeln('$indent  NavigationRailDestination(');
    buffer.writeln('$indent    icon: Icon(Icons.search_outlined),');
    buffer.writeln('$indent    selectedIcon: Icon(Icons.search_rounded),');
    buffer.writeln('$indent    label: Text(\'Search\'),');
    buffer.writeln('$indent  ),');
    buffer.writeln('$indent  NavigationRailDestination(');
    buffer.writeln('$indent    icon: Icon(Icons.person_outlined),');
    buffer.writeln('$indent    selectedIcon: Icon(Icons.person_rounded),');
    buffer.writeln('$indent    label: Text(\'Profile\'),');
    buffer.writeln('$indent  ),');
    buffer.writeln('$indent],');

    if (hasThemeWrapper) {
      buffer.writeln('  ),');
      buffer.write(')');
    } else {
      buffer.write(')');
    }

    return buffer.toString();
  }
}
