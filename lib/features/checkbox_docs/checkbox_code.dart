import 'bloc/checkbox_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class CheckboxCodeGenerator {
  static String generate(CheckboxConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Checkbox(');
    buffer.writeln('  value: ${state.value},');
    if (state.tristate) {
      buffer.writeln('  tristate: true,');
    }
    if (state.autofocus) {
      buffer.writeln('  autofocus: true,');
    }
    if (state.activeColor != null) {
      buffer.writeln('  activeColor: ${CodeGenUtils.colorToString(state.activeColor!)},');
    }
    if (state.checkColor != null) {
      buffer.writeln('  checkColor: ${CodeGenUtils.colorToString(state.checkColor!)},');
    }
    buffer.writeln('  onChanged: (bool? newValue) {');
    buffer.writeln('    // Handle state update');
    buffer.writeln('  },');
    buffer.write(')');
    return buffer.toString();
  }
}
