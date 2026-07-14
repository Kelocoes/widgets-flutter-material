import 'bloc/alert_dialog_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class AlertDialogCodeGenerator {
  static String generate(AlertDialogConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('showDialog(');
    buffer.writeln('  context: context,');
    buffer.writeln('  builder: (BuildContext context) {');
    buffer.writeln('    return AlertDialog(');
    
    if (state.showIcon) {
      buffer.writeln('      icon: const Icon(Icons.info),');
      if (state.iconColor != null) {
        final iconColorStr = CodeGenUtils.colorToString(state.iconColor!);
        buffer.writeln('      iconColor: $iconColorStr,');
      }
    }

    if (state.title.isNotEmpty) {
      buffer.writeln('      title: const Text(\'${state.title.replaceAll("'", "\\'")}\'),');
    }

    if (state.content.isNotEmpty) {
      buffer.writeln('      content: const Text(\'${state.content.replaceAll("'", "\\'")}\'),');
    }

    if (state.backgroundColor != null) {
      final bgColorStr = CodeGenUtils.colorToString(state.backgroundColor!);
      buffer.writeln('      backgroundColor: $bgColorStr,');
    }

    if (state.elevation != 6.0) {
      buffer.writeln('      elevation: ${state.elevation},');
    }

    if (state.scrollable) {
      buffer.writeln('      scrollable: true,');
    }

    buffer.writeln('      actions: [');
    buffer.writeln('        TextButton(');
    buffer.writeln('          onPressed: () => Navigator.of(context).pop(),');
    buffer.writeln('          child: const Text(\'Cancel\'),');
    buffer.writeln('        ),');
    buffer.writeln('        TextButton(');
    buffer.writeln('          onPressed: () => Navigator.of(context).pop(),');
    buffer.writeln('          child: const Text(\'OK\'),');
    buffer.writeln('        ),');
    buffer.writeln('      ],');

    buffer.writeln('    );');
    buffer.writeln('  },');
    buffer.writeln(');');
    return buffer.toString();
  }
}
