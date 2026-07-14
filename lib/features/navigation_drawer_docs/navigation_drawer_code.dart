import 'bloc/navigation_drawer_state.dart';
import '../../shared/utils/code_gen_utils.dart';


class NavigationDrawerCodeGenerator {
  static String generate(NavigationDrawerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('NavigationDrawer(');
    buffer.writeln('  selectedIndex: ${state.selectedIndex},');
    buffer.writeln('  onDestinationSelected: (int index) {');
    buffer.writeln('    // Handle selection');
    buffer.writeln('  },');
    if (state.elevation != 1.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }
    if (state.shadowColor != null) {
      buffer.writeln('  shadowColor: ${CodeGenUtils.colorToString(state.shadowColor!)},');
    }
    if (state.surfaceTintColor != null) {
      buffer.writeln('  surfaceTintColor: ${CodeGenUtils.colorToString(state.surfaceTintColor!)},');
    }

    buffer.writeln('  children: const [');
    buffer.writeln('    Padding(');
    buffer.writeln('      padding: EdgeInsets.fromLTRB(28, 16, 16, 10),');
    buffer.writeln('      child: Text(\'Header Title\'),');
    buffer.writeln('    ),');
    buffer.writeln('    NavigationDrawerDestination(');
    buffer.writeln('      icon: Icon(Icons.inbox_outlined),');
    buffer.writeln('      selectedIcon: Icon(Icons.inbox),');
    buffer.writeln('      label: Text(\'Inbox\'),');
    buffer.writeln('    ),');
    buffer.writeln('    NavigationDrawerDestination(');
    buffer.writeln('      icon: Icon(Icons.send_outlined),');
    buffer.writeln('      selectedIcon: Icon(Icons.send),');
    buffer.writeln('      label: Text(\'Outbox\'),');
    buffer.writeln('    ),');
    buffer.writeln('    Divider(indent: 28, endIndent: 28),');
    buffer.writeln('    NavigationDrawerDestination(');
    buffer.writeln('      icon: Icon(Icons.archive_outlined),');
    buffer.writeln('      selectedIcon: Icon(Icons.archive),');
    buffer.writeln('      label: Text(\'Archive\'),');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}
