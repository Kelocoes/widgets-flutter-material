import 'bloc/switch_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class SwitchCodeGenerator {
  static String generate(SwitchConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Switch.adaptive(');
    buffer.writeln('  value: ${state.value},');
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (bool newValue) {');
      buffer.writeln('    // Handle state update');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
    }

    if (state.activeColor != null) {
      buffer.writeln('  activeThumbColor: ${CodeGenUtils.colorToString(state.activeColor!)},');
    }
    if (state.activeTrackColor != null) {
      buffer.writeln('  activeTrackColor: ${CodeGenUtils.colorToString(state.activeTrackColor!)},');
    }
    if (state.inactiveThumbColor != null) {
      buffer.writeln('  inactiveThumbColor: ${CodeGenUtils.colorToString(state.inactiveThumbColor!)},');
    }
    if (state.inactiveTrackColor != null) {
      buffer.writeln('  inactiveTrackColor: ${CodeGenUtils.colorToString(state.inactiveTrackColor!)},');
    }

    buffer.write(')');
    return buffer.toString();
  }

}
