import 'bloc/range_slider_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class RangeSliderCodeGenerator {
  static String generate(RangeSliderConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('RangeSlider(');
    buffer.writeln('  values: RangeValues(${state.startValue.toStringAsFixed(1)}, ${state.endValue.toStringAsFixed(1)}),');
    if (state.min != 0.0) {
      buffer.writeln('  min: ${state.min.toStringAsFixed(1)},');
    }
    if (state.max != 100.0) {
      buffer.writeln('  max: ${state.max.toStringAsFixed(1)},');
    }
    if (state.divisions != null) {
      buffer.writeln('  divisions: ${state.divisions},');
    }
    if (state.useLabels) {
      final startLabel = state.startValue.toStringAsFixed(state.divisions != null ? 0 : 1);
      final endLabel = state.endValue.toStringAsFixed(state.divisions != null ? 0 : 1);
      buffer.writeln('  labels: RangeLabels(\'$startLabel\', \'$endLabel\'),');
    }
    if (state.hasActiveColor) {
      buffer.writeln('  activeColor: ${CodeGenUtils.colorToString(state.activeColor)},');
    }
    if (state.hasInactiveColor) {
      buffer.writeln('  inactiveColor: ${CodeGenUtils.colorToString(state.inactiveColor)},');
    }
    
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (RangeValues newValues) {');
      buffer.writeln('    // Handle values update');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
    }
    
    buffer.write(')');
    return buffer.toString();
  }
}
