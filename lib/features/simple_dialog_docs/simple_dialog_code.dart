import 'bloc/simple_dialog_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class SimpleDialogCodeGenerator {
  static String generate(SimpleDialogConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// Call showDialog to display this SimpleDialog:');
    buffer.writeln('final String? result = await showDialog<String>(');
    buffer.writeln('  context: context,');
    if (!state.barrierDismissible) {
      buffer.writeln('  barrierDismissible: false,');
    }
    buffer.writeln('  builder: (BuildContext context) {');
    buffer.writeln('    return SimpleDialog(');
    buffer.writeln('      title: const Text(\'${state.title}\'),');
    if (state.elevation != 6.0) {
      buffer.writeln('      elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('      backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }
    if (state.shadowColor != null) {
      buffer.writeln('      shadowColor: ${CodeGenUtils.colorToString(state.shadowColor!)},');
    }
    if (state.surfaceTintColor != null) {
      buffer.writeln('      surfaceTintColor: ${CodeGenUtils.colorToString(state.surfaceTintColor!)},');
    }
    if (state.clipBehavior != Clip.none) {
      buffer.writeln('      clipBehavior: ${state.clipBehavior},');
    }
    buffer.writeln('      children: <Widget>[');
    buffer.writeln('        SimpleDialogOption(');
    buffer.writeln('          onPressed: () {');
    buffer.writeln('            Navigator.pop(context, \'user1@gmail.com\');');
    buffer.writeln('          },');
    buffer.writeln('          child: const Row(');
    buffer.writeln('            children: [');
    buffer.writeln('              Icon(Icons.account_circle, size: 36),');
    buffer.writeln('              SizedBox(width: 12),');
    buffer.writeln('              Text(\'user1@gmail.com\'),');
    buffer.writeln('            ],');
    buffer.writeln('          ),');
    buffer.writeln('        ),');
    buffer.writeln('        SimpleDialogOption(');
    buffer.writeln('          onPressed: () {');
    buffer.writeln('            Navigator.pop(context, \'user2@gmail.com\');');
    buffer.writeln('          },');
    buffer.writeln('          child: const Row(');
    buffer.writeln('            children: [');
    buffer.writeln('              Icon(Icons.account_circle, size: 36),');
    buffer.writeln('              SizedBox(width: 12),');
    buffer.writeln('              Text(\'user2@gmail.com\'),');
    buffer.writeln('            ],');
    buffer.writeln('          ),');
    buffer.writeln('        ),');
    buffer.writeln('        SimpleDialogOption(');
    buffer.writeln('          onPressed: () {');
    buffer.writeln('            Navigator.pop(context, \'Add Account\');');
    buffer.writeln('          },');
    buffer.writeln('          child: const Row(');
    buffer.writeln('            children: [');
    buffer.writeln('              Icon(Icons.add, size: 36),');
    buffer.writeln('              SizedBox(width: 12),');
    buffer.writeln('              Text(\'Add Account\'),');
    buffer.writeln('            ],');
    buffer.writeln('          ),');
    buffer.writeln('        ),');
    buffer.writeln('      ],');
    buffer.writeln('    );');
    buffer.writeln('  },');
    buffer.write(');');
    return buffer.toString();
  }
}
