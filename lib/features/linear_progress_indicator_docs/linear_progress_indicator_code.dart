
import 'bloc/linear_progress_indicator_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class LinearProgressIndicatorCodeGenerator {
  static String generate(LinearProgressIndicatorConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('LinearProgressIndicator(');

    if (!state.isIndeterminate) {
      buffer.writeln('  value: ${state.value.toStringAsFixed(2)},');
    }
    if (state.minHeight != 4.0) {
      buffer.writeln('  minHeight: ${state.minHeight.toStringAsFixed(1)},');
    }
    if (state.borderRadius != 0.0) {
      buffer.writeln('  borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(1)}),');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }
    if (state.valueColor != null) {
      buffer.writeln('  valueColor: AlwaysStoppedAnimation<Color>(');
      buffer.writeln('    ${CodeGenUtils.colorToString(state.valueColor!)},');
      buffer.writeln('  ),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}