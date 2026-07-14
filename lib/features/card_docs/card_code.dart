import 'package:flutter/material.dart';
import 'bloc/card_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class CardCodeGenerator {
  static String generate(CardConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Card(');

    if (state.elevation != 4.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    if (state.shadowColor != Colors.black) {
      buffer.writeln('  shadowColor: ${CodeGenUtils.colorToString(state.shadowColor)},');
    }
    if (state.color != Colors.white) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color)},');
    }
    if (state.clipBehavior != Clip.none) {
      buffer.writeln('  clipBehavior: ${state.clipBehavior},');
    }
    if (state.marginAll != 16.0) {
      buffer.writeln('  margin: const EdgeInsets.all(${state.marginAll.toStringAsFixed(0)}),');
    }
    if (state.borderRadius != 12.0) {
      buffer.writeln('  shape: RoundedRectangleBorder(');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('  ),');
    }

    buffer.writeln('  child: Padding(');
    buffer.writeln('    padding: const EdgeInsets.all(16.0),');
    buffer.writeln('    child: Column(');
    buffer.writeln('      mainAxisSize: MainAxisSize.min,');
    buffer.writeln('      crossAxisAlignment: CrossAxisAlignment.start,');
    buffer.writeln('      children: [');
    buffer.writeln("        const Text('Card Content'),");
    if (state.showActions) {
      buffer.writeln('        Row(');
      buffer.writeln('          mainAxisAlignment: MainAxisAlignment.end,');
      buffer.writeln('          children: [');
      buffer.writeln('            TextButton(');
      buffer.writeln('              onPressed: () {},');
      buffer.writeln("              child: const Text('${state.action1Label}'),");
      buffer.writeln('            ),');
      buffer.writeln('            const SizedBox(width: 8),');
      buffer.writeln('            TextButton(');
      buffer.writeln('              onPressed: () {},');
      buffer.writeln("              child: const Text('${state.action2Label}'),");
      buffer.writeln('            ),');
      buffer.writeln('          ],');
      buffer.writeln('        ),');
    }
    buffer.writeln('      ],');
    buffer.writeln('    ),');
    buffer.writeln('  ),');

    buffer.write(')');
    return buffer.toString();
  }
}
