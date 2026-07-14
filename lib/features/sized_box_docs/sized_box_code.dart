import 'bloc/sized_box_state.dart';

class SizedBoxCodeGenerator {
  static String generate(SizedBoxConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('SizedBox(');
    if (state.hasWidth) {
      buffer.writeln('  width: ${state.width.toStringAsFixed(1)},');
    }
    if (state.hasHeight) {
      buffer.writeln('  height: ${state.height.toStringAsFixed(1)},');
    }
    buffer.writeln('  child: Container(');
    buffer.writeln('    color: Colors.blue,');
    buffer.writeln('    child: const Center(');
    buffer.writeln('      child: Text(\'SizedBox Child\'),');
    buffer.writeln('    ),');
    buffer.writeln('  ),');
    buffer.write(')');
    return buffer.toString();
  }
}
