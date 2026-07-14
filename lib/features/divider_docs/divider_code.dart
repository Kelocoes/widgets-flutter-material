import 'bloc/divider_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class DividerCodeGenerator {
  static String generate(DividerConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Divider(');
    if (state.height != null) {
      buffer.writeln('  height: ${state.height},');
    }
    if (state.thickness != null) {
      buffer.writeln('  thickness: ${state.thickness},');
    }
    if (state.indent != null) {
      buffer.writeln('  indent: ${state.indent},');
    }
    if (state.endIndent != null) {
      buffer.writeln('  endIndent: ${state.endIndent},');
    }
    if (state.color != null) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.color!)},');
    }
    buffer.write(')');
    return buffer.toString();
  }
}
