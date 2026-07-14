import 'package:flutter/material.dart';
import 'bloc/drawer_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class DrawerCodeGenerator {
  static String generate(DrawerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Drawer(');

    if (state.width != 304.0) {
      buffer.writeln('  width: ${state.width.toStringAsFixed(1)},');
    }
    if (state.elevation != 1.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.backgroundColor != Colors.white) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }
    if (state.shadowColor != Colors.transparent) {
      buffer.writeln('  shadowColor: ${CodeGenUtils.colorToString(state.shadowColor)},');
    }
    if (state.surfaceTintColor != Colors.transparent) {
      buffer.writeln('  surfaceTintColor: ${CodeGenUtils.colorToString(state.surfaceTintColor)},');
    }
    if (state.clipBehavior != Clip.none) {
      buffer.writeln('  clipBehavior: ${state.clipBehavior},');
    }
    if (state.borderRadius != 16.0) {
      buffer.writeln('  shape: RoundedRectangleBorder(');
      buffer.writeln('    borderRadius: BorderRadius.horizontal(');
      buffer.writeln('      right: Radius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('    ),');
      buffer.writeln('  ),');
    }

    buffer.writeln('  child: ListView(');
    buffer.writeln('    padding: EdgeInsets.zero,');
    buffer.writeln('    children: [');
    buffer.writeln('      const UserAccountsDrawerHeader(');
    buffer.writeln('        currentAccountPicture: CircleAvatar(');
    buffer.writeln('          child: Icon(Icons.person),');
    buffer.writeln('        ),');
    buffer.writeln('        accountName: Text(\'Flutter User\'),');
    buffer.writeln('        accountEmail: Text(\'user@flutter.dev\'),');
    buffer.writeln('      ),');
    buffer.writeln('      ListTile(');
    buffer.writeln('        leading: const Icon(Icons.home),');
    buffer.writeln('        title: const Text(\'Home\'),');
    buffer.writeln('        onTap: () {},');
    buffer.writeln('      ),');
    buffer.writeln('      ListTile(');
    buffer.writeln('        leading: const Icon(Icons.settings),');
    buffer.writeln('        title: const Text(\'Settings\'),');
    buffer.writeln('        onTap: () {},');
    buffer.writeln('      ),');
    buffer.writeln('    ],');
    buffer.writeln('  ),');
    buffer.write(')');
    return buffer.toString();
  }
}
